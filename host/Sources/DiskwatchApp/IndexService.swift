import CoreServices
import Darwin
import Foundation

enum IndexPath {
    static func contains(_ parent: String, _ child: String) -> Bool {
        if child == parent { return true }
        if parent == "/" { return child.hasPrefix("/") }
        return child.hasPrefix(parent + "/")
    }
}

enum UnitKind: String, Sendable {
    case root
    case whole
    case repo
    case worktree
    case build
}

struct UnitInfo: Equatable, Sendable {
    var path: String
    var kind: UnitKind
    var bytes: Int64
    var newest: TimeInterval
}

struct Markers: OptionSet, Sendable {
    let rawValue: UInt8
    init(rawValue: UInt8) { self.rawValue = rawValue }

    static let cacheTag = Markers(rawValue: 1)
    static let gitDir = Markers(rawValue: 2)
    static let gitFile = Markers(rawValue: 4)
    static let rustInfo = Markers(rawValue: 8)
}

struct DirectoryListing: Equatable, Sendable {
    var direct: Int64 = 0
    var newest: Int64 = 0
    var markers: Markers = []
    var subdirs: [String] = []
}

enum ReadFailure: Error, Equatable, Sendable {
    case missing
    case denied
    case other(Int32)
}

enum DirectoryReader {
    private static let bufferSize = 256 * 1024
    private static let objectRegular: UInt32 = 1  // VREG
    private static let objectDirectory: UInt32 = 2  // VDIR

    static func read(_ path: String, device: dev_t) -> Result<DirectoryListing, ReadFailure> {
        let fd = open(path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else { return .failure(failure(errno)) }
        defer { close(fd) }

        var request = attrlist()
        request.bitmapcount = u_short(ATTR_BIT_MAP_COUNT)
        request.commonattr =
            bits(ATTR_CMN_RETURNED_ATTRS) | bits(ATTR_CMN_NAME) | bits(ATTR_CMN_ERROR) | bits(ATTR_CMN_DEVID)
            | bits(ATTR_CMN_OBJTYPE) | bits(ATTR_CMN_MODTIME)
        request.fileattr = bits(ATTR_FILE_LINKCOUNT) | bits(ATTR_FILE_ALLOCSIZE)
        let buffer = UnsafeMutableRawPointer.allocate(byteCount: bufferSize, alignment: 16)
        defer { buffer.deallocate() }

        var listing = DirectoryListing()
        while true {
            let count = getattrlistbulk(fd, &request, buffer, bufferSize, 0)
            if count == 0 { break }
            if count < 0 {
                if errno == EINTR { continue }
                return .failure(failure(errno))
            }
            var entry = buffer
            for _ in 0..<count {
                let length = Int(entry.loadUnaligned(as: UInt32.self))
                defer { entry += length }
                var cursor = entry + 4
                let returned = cursor.loadUnaligned(as: attribute_set_t.self)
                cursor += MemoryLayout<attribute_set_t>.size
                let common = returned.commonattr
                if common & bits(ATTR_CMN_ERROR) != 0 {
                    let error = cursor.loadUnaligned(as: UInt32.self)
                    cursor += 4
                    if error != 0 { continue }
                }
                var name = ""
                if common & bits(ATTR_CMN_NAME) != 0 {
                    let reference = cursor.loadUnaligned(as: attrreference_t.self)
                    let start = cursor + Int(reference.attr_dataoffset)
                    let bytes = UnsafeRawBufferPointer(start: start, count: max(0, Int(reference.attr_length) - 1))
                    name = String(decoding: bytes, as: UTF8.self)
                    cursor += MemoryLayout<attrreference_t>.size
                }
                var entryDevice = device
                if common & bits(ATTR_CMN_DEVID) != 0 {
                    entryDevice = cursor.loadUnaligned(as: dev_t.self)
                    cursor += MemoryLayout<dev_t>.size
                }
                var type: UInt32 = 0
                if common & bits(ATTR_CMN_OBJTYPE) != 0 {
                    type = cursor.loadUnaligned(as: UInt32.self)
                    cursor += 4
                }
                if common & bits(ATTR_CMN_MODTIME) != 0 {
                    let time = cursor.loadUnaligned(as: timespec.self)
                    cursor += MemoryLayout<timespec>.size
                    listing.newest = max(listing.newest, Int64(time.tv_sec))
                }
                var links: UInt32 = 1
                if returned.fileattr & bits(ATTR_FILE_LINKCOUNT) != 0 {
                    links = cursor.loadUnaligned(as: UInt32.self)
                    cursor += 4
                }
                var allocated: Int64 = 0
                if returned.fileattr & bits(ATTR_FILE_ALLOCSIZE) != 0 {
                    allocated = cursor.loadUnaligned(as: Int64.self)
                    cursor += 8
                }
                switch type {
                case objectDirectory:
                    if name == ".git" { listing.markers.insert(.gitDir) }
                    if entryDevice == device { listing.subdirs.append(name) }
                case objectRegular:
                    if name == "CACHEDIR.TAG" { listing.markers.insert(.cacheTag) }
                    if name == ".rustc_info.json" { listing.markers.insert(.rustInfo) }
                    if name == ".git" { listing.markers.insert(.gitFile) }
                    listing.direct += allocated / Int64(max(1, links))
                default:
                    listing.direct += allocated
                }
            }
        }
        return .success(listing)
    }

    private static func bits<T: BinaryInteger>(_ value: T) -> attrgroup_t {
        attrgroup_t(truncatingIfNeeded: value)
    }

    private static func failure(_ code: Int32) -> ReadFailure {
        switch code {
        case ENOENT, ENOTDIR, ELOOP: return .missing
        case EACCES, EPERM: return .denied
        default: return .other(code)
        }
    }

    static func device(of path: String) -> dev_t? {
        var info = stat()
        guard lstat(path, &info) == 0 else { return nil }
        return info.st_dev
    }
}

final class SizeIndex {
    struct Node {
        var name: String
        var parent: Int32
        var children: [Int32] = []
        var direct: Int64 = 0
        var newest: Int64 = 0
        var markers: Markers = []
        var live = true
    }

    enum RootState: UInt8, Sendable {
        case ok = 0
        case missing = 1
        case denied = 2

        var label: String {
            switch self {
            case .ok: return "ok"
            case .missing: return "missing"
            case .denied: return "denied"
            }
        }
    }

    let roots: [String]
    let whole: [String]
    private var nodes: [Node] = []
    private var freeIds: [Int32] = []
    private var rootIds: [String: Int32] = [:]
    private var devices: [String: dev_t] = [:]
    private(set) var rootStates: [String: RootState] = [:]
    var foldersRead = 0 {
        didSet { if foldersRead % 5000 == 0 { progress?(foldersRead) } }
    }
    var progress: ((Int) -> Void)?

    var nodeCount: Int { nodes.count - freeIds.count }

    init(roots: [String], whole: [String]) {
        self.roots = roots
        self.whole = whole
        for root in roots {
            rootIds[root] = makeNode(name: root, parent: -1)
            rootStates[root] = .missing
        }
    }

    var layout: String { (roots + ["--"] + whole).joined(separator: "\n") }

    func scanAll() {
        for root in roots { scanRoot(root) }
    }

    func scanRoot(_ root: String) {
        guard let id = rootIds[root] else { return }
        removeChildren(of: id)
        nodes[Int(id)].direct = 0
        nodes[Int(id)].newest = 0
        nodes[Int(id)].markers = []
        guard let device = DirectoryReader.device(of: root) else {
            rootStates[root] = .missing
            return
        }
        devices[root] = device
        switch DirectoryReader.read(root, device: device) {
        case .success(let listing):
            rootStates[root] = .ok
            apply(listing, to: id, path: root, device: device)
        case .failure(.denied):
            rootStates[root] = .denied
        case .failure:
            rootStates[root] = .missing
        }
    }

    func refresh(_ rawPath: String, recursive: Bool) {
        let path = Self.normalize(rawPath)
        guard let root = roots.first(where: { IndexPath.contains($0, path) }) else { return }
        if path == root && (recursive || rootStates[root] != .ok) {
            scanRoot(root)
            return
        }
        guard let device = devices[root] else {
            scanRoot(root)
            return
        }
        var target = path
        var id = lookup(target)
        var deep = recursive
        while id == nil && target != root {
            target = (target as NSString).deletingLastPathComponent
            id = lookup(target)
            deep = false
        }
        guard let id else { return }
        if target == root && rootStates[root] != .ok {
            scanRoot(root)
            return
        }
        switch DirectoryReader.read(target, device: device) {
        case .success(let listing):
            if deep { removeChildren(of: id) }
            apply(listing, to: id, path: target, device: device)
        case .failure:
            if id == rootIds[root] {
                scanRoot(root)
            } else {
                remove(id)
                refresh((target as NSString).deletingLastPathComponent, recursive: false)
            }
        }
    }

    private func apply(_ listing: DirectoryListing, to id: Int32, path: String, device: dev_t) {
        foldersRead += 1
        nodes[Int(id)].direct = listing.direct
        nodes[Int(id)].newest = listing.newest
        nodes[Int(id)].markers = listing.markers
        var existing: [String: Int32] = [:]
        for child in nodes[Int(id)].children { existing[nodes[Int(child)].name] = child }
        var kept: [Int32] = []
        var added: [Int32] = []
        for name in listing.subdirs {
            if let child = existing.removeValue(forKey: name) {
                kept.append(child)
            } else {
                added.append(makeNode(name: name, parent: id))
            }
        }
        for child in existing.values { freeSubtree(child) }
        nodes[Int(id)].children = kept + added
        scanTrees(added.map { ($0, path + "/" + nodes[Int($0)].name) }, device: device)
    }

    private func scanTrees(_ starts: [(Int32, String)], device: dev_t) {
        var pending = starts
        while !pending.isEmpty {
            let batch = Array(pending.suffix(Self.batchSize))
            pending.removeLast(batch.count)
            var results = [Result<DirectoryListing, ReadFailure>?](repeating: nil, count: batch.count)
            results.withUnsafeMutableBufferPointer { slots in
                DispatchQueue.concurrentPerform(iterations: batch.count) { index in
                    slots[index] = DirectoryReader.read(batch[index].1, device: device)
                }
            }
            for ((id, path), result) in zip(batch, results) {
                foldersRead += 1
                guard case .success(let listing) = result else { continue }
                nodes[Int(id)].direct = listing.direct
                nodes[Int(id)].newest = listing.newest
                nodes[Int(id)].markers = listing.markers
                for name in listing.subdirs {
                    let child = makeNode(name: name, parent: id)
                    nodes[Int(id)].children.append(child)
                    pending.append((child, path + "/" + name))
                }
            }
        }
    }

    private static let batchSize = 512

    func resolve(_ rawPath: String) -> (path: String, exact: Bool)? {
        var target = Self.normalize(rawPath)
        guard let root = roots.first(where: { IndexPath.contains($0, target) }) else { return nil }
        var exact = true
        while lookup(target) == nil && target != root {
            target = (target as NSString).deletingLastPathComponent
            exact = false
        }
        return (target, exact)
    }

    func units() -> [UnitInfo] {
        var wholeIds: Set<Int32> = []
        for path in whole { if let id = lookup(path) { wholeIds.insert(id) } }
        var result: [UnitInfo] = []
        for root in roots {
            guard let rootId = rootIds[root] else { continue }
            result.append(UnitInfo(path: root, kind: wholeIds.contains(rootId) ? .whole : .root, bytes: 0, newest: 0))
            var stack: [(Int32, Int)] = [(rootId, result.count - 1)]
            while let (id, unitIndex) = stack.popLast() {
                let node = nodes[Int(id)]
                var owner = unitIndex
                if id != rootId, let kind = Self.unitKind(node, isWhole: wholeIds.contains(id), inside: result[unitIndex].kind) {
                    result.append(UnitInfo(path: path(of: id), kind: kind, bytes: 0, newest: 0))
                    owner = result.count - 1
                }
                result[owner].bytes += node.direct
                result[owner].newest = max(result[owner].newest, TimeInterval(node.newest))
                for child in node.children { stack.append((child, owner)) }
            }
        }
        return result
    }

    static func unitKind(_ node: Node, isWhole: Bool, inside parent: UnitKind) -> UnitKind? {
        if isWhole { return .whole }
        if parent == .whole || parent == .build { return nil }
        if !node.markers.isDisjoint(with: [.cacheTag, .rustInfo]) { return .build }
        if node.markers.contains(.gitFile) { return .worktree }
        if node.markers.contains(.gitDir) { return .repo }
        return nil
    }

    func lookup(_ rawPath: String) -> Int32? {
        let path = Self.normalize(rawPath)
        guard let root = roots.first(where: { IndexPath.contains($0, path) }), var id = rootIds[root] else {
            return nil
        }
        let rest = path.dropFirst(root.count)
        for component in rest.split(separator: "/") {
            guard let child = nodes[Int(id)].children.first(where: { nodes[Int($0)].name == component }) else {
                return nil
            }
            id = child
        }
        return id
    }

    func path(of id: Int32) -> String {
        var parts: [String] = []
        var current = id
        while current >= 0 {
            parts.append(nodes[Int(current)].name)
            current = nodes[Int(current)].parent
        }
        return parts.reversed().joined(separator: "/")
    }

    private func makeNode(name: String, parent: Int32) -> Int32 {
        let node = Node(name: name, parent: parent)
        if let id = freeIds.popLast() {
            nodes[Int(id)] = node
            return id
        }
        nodes.append(node)
        return Int32(nodes.count - 1)
    }

    private func remove(_ id: Int32) {
        let parent = nodes[Int(id)].parent
        if parent >= 0 { nodes[Int(parent)].children.removeAll { $0 == id } }
        freeSubtree(id)
    }

    private func removeChildren(of id: Int32) {
        for child in nodes[Int(id)].children { freeSubtree(child) }
        nodes[Int(id)].children = []
    }

    private func freeSubtree(_ start: Int32) {
        var stack = [start]
        while let id = stack.popLast() {
            stack.append(contentsOf: nodes[Int(id)].children)
            nodes[Int(id)] = Node(name: "", parent: -1, live: false)
            freeIds.append(id)
        }
    }

    static func normalize(_ path: String) -> String {
        var result = path
        while result.count > 1, result.hasSuffix("/") { result.removeLast() }
        return result
    }

    private static let magic = Array("DWX1".utf8)

    func snapshot(eventId: UInt64, volume: String) -> Data {
        var writer = ByteWriter()
        writer.bytes(Self.magic)
        writer.u64(eventId)
        writer.string(volume)
        writer.string(layout)
        for root in roots {
            writer.u8(rootStates[root, default: .missing].rawValue)
            var stack = [rootIds[root]!]
            while let id = stack.popLast() {
                let node = nodes[Int(id)]
                writer.string(node.name)
                writer.i64(node.direct)
                writer.i64(node.newest)
                writer.u8(node.markers.rawValue)
                writer.u32(UInt32(node.children.count))
                stack.append(contentsOf: node.children.reversed())
            }
        }
        return writer.data
    }

    static func restore(
        _ data: Data, roots: [String], whole: [String]
    ) -> (index: SizeIndex, eventId: UInt64, volume: String)? {
        var reader = ByteReader(data: data)
        guard reader.bytes(magic.count) == magic, let eventId = reader.u64(), let volume = reader.string(),
            let layout = reader.string()
        else { return nil }
        let index = SizeIndex(roots: roots, whole: whole)
        guard layout == index.layout else { return nil }
        for root in roots {
            guard let stateRaw = reader.u8(), let state = RootState(rawValue: stateRaw), let rootId = index.rootIds[root]
            else { return nil }
            index.rootStates[root] = state
            index.devices[root] = DirectoryReader.device(of: root)
            var stack: [(Int32, UInt32)] = []
            var first = true
            repeat {
                guard let name = reader.string(), let direct = reader.i64(), let newest = reader.i64(),
                    let markers = reader.u8(), let childCount = reader.u32()
                else { return nil }
                let id: Int32
                if first {
                    guard name == root else { return nil }
                    id = rootId
                    first = false
                } else {
                    guard let top = stack.popLast() else { return nil }
                    stack.append((top.0, top.1 - 1))
                    id = index.makeNode(name: name, parent: top.0)
                    index.nodes[Int(top.0)].children.append(id)
                }
                index.nodes[Int(id)].direct = direct
                index.nodes[Int(id)].newest = newest
                index.nodes[Int(id)].markers = Markers(rawValue: markers)
                stack.append((id, childCount))
                while let top = stack.last, top.1 == 0 { stack.removeLast() }
            } while !stack.isEmpty
        }
        guard reader.atEnd else { return nil }
        return (index, eventId, volume)
    }
}

struct ByteWriter {
    var data = Data()

    mutating func bytes(_ value: [UInt8]) { data.append(contentsOf: value) }
    mutating func u8(_ value: UInt8) { data.append(value) }
    mutating func u32(_ value: UInt32) { withUnsafeBytes(of: value.littleEndian) { data.append(contentsOf: $0) } }
    mutating func u64(_ value: UInt64) { withUnsafeBytes(of: value.littleEndian) { data.append(contentsOf: $0) } }
    mutating func i64(_ value: Int64) { u64(UInt64(bitPattern: value)) }

    mutating func string(_ value: String) {
        let utf8 = Array(value.utf8)
        u32(UInt32(utf8.count))
        data.append(contentsOf: utf8)
    }
}

struct ByteReader {
    let data: Data
    var offset: Int

    init(data: Data) {
        self.data = data
        offset = data.startIndex
    }

    var atEnd: Bool { offset == data.endIndex }

    mutating func bytes(_ count: Int) -> [UInt8]? {
        guard count >= 0, data.endIndex - offset >= count else { return nil }
        defer { offset += count }
        return Array(data[offset..<offset + count])
    }

    mutating func u8() -> UInt8? { bytes(1)?.first }

    mutating func u32() -> UInt32? {
        guard let raw = bytes(4) else { return nil }
        return raw.enumerated().reduce(0) { $0 | UInt32($1.element) << (8 * UInt32($1.offset)) }
    }

    mutating func u64() -> UInt64? {
        guard let raw = bytes(8) else { return nil }
        return raw.enumerated().reduce(0) { $0 | UInt64($1.element) << (8 * UInt64($1.offset)) }
    }

    mutating func i64() -> Int64? { u64().map { Int64(bitPattern: $0) } }

    mutating func string() -> String? {
        guard let count = u32(), let raw = bytes(Int(count)) else { return nil }
        return String(bytes: raw, encoding: .utf8)
    }
}

struct IndexReport {
    var live: Bool
    var units: [UnitInfo]
    var rootStates: [String: SizeIndex.RootState]
    var folders: Int

    /// Encode into TSV rows matching `apple.decode_index_snapshot`.
    func encodeRows() -> [String] {
        var rows: [String] = []
        rows.reserveCapacity(1 + rootStates.count + units.count)
        rows.append("H\t\(live ? 1 : 0)\t\(folders)")
        for (root, state) in rootStates.sorted(by: { $0.key < $1.key }) {
            rows.append("R\t\(state.label)\t\(root)")
        }
        for unit in units {
            let newestMs = Int64(unit.newest * 1000.0)
            rows.append("U\t\(unit.kind.rawValue)\t\(unit.bytes)\t\(newestMs)\t\(unit.path)")
        }
        return rows
    }
}

final class IndexService {
    private let queue = DispatchQueue(label: "com.ianzepp.diskwatch-faber.index", qos: .utility)
    private let roots: [String]
    private let whole: [String]
    private let snapshotURL: URL
    private var index: SizeIndex
    private var stream: FSEventStreamRef?
    private var lastEventId: FSEventStreamEventId = 0
    private var live = false
    private var dirty = false
    private var volumeId = ""
    private var saveTimer: DispatchSourceTimer?
    private var pendingShallow: [String: FSEventStreamEventId] = [:]
    private var pendingDeep: [String: FSEventStreamEventId] = [:]
    private var nextRead: [String: Date] = [:]
    private var flushScheduled = false
    private var lastSlowLog: [String: Date] = [:]
    private var nextFlush = Date.distantPast
    private let eventQueue = DispatchQueue(label: "com.ianzepp.diskwatch-faber.events", qos: .utility)
    private let inboxLock = NSLock()
    private var inbox: [(String, FSEventStreamEventFlags, FSEventStreamEventId)] = []
    private var inboxHistoryDone = false
    private var drainScheduled = false
    private static let readDuty = 0.1

    var onProgress: ((Int) -> Void)?
    var onLive: (() -> Void)?

    init(roots: [String], whole: [String], snapshotURL: URL) {
        self.roots = roots
        self.whole = whole
        self.snapshotURL = snapshotURL
        index = SizeIndex(roots: roots, whole: whole)
    }

    func start() {
        queue.async { self.boot() }
    }

    func report(_ done: @escaping (IndexReport) -> Void) {
        queue.async {
            let report = IndexReport(
                live: self.live,
                units: self.index.units(),
                rootStates: self.index.rootStates,
                folders: self.index.nodeCount
            )
            DispatchQueue.main.async { done(report) }
        }
    }

    func rescan() {
        queue.async {
            self.live = false
            self.fullScan()
            self.markLive()
        }
    }

    func saveNow() {
        queue.sync { self.save() }
    }

    static func scanSync(roots: [String], whole: [String]) -> IndexReport {
        let index = SizeIndex(roots: roots, whole: whole)
        index.scanAll()
        return IndexReport(
            live: true,
            units: index.units(),
            rootStates: index.rootStates,
            folders: index.nodeCount
        )
    }

    private func boot() {
        volumeId = Self.volumeId(for: NSHomeDirectory())
        let since: FSEventStreamEventId
        if let data = try? Data(contentsOf: snapshotURL),
            let restored = SizeIndex.restore(data, roots: roots, whole: whole),
            restored.volume == volumeId, restored.eventId > 0
        {
            index = restored.index
            attachProgress()
            since = restored.eventId
            hostLog("restored \(index.nodeCount) folders; replaying changes since event \(since)")
            for root in roots where index.rootStates[root] != .ok { index.scanRoot(root) }
        } else {
            since = FSEventsGetCurrentEventId()
            fullScan()
        }
        lastEventId = since
        startStream(since: since)
        let timer = DispatchSource.makeTimerSource(queue: queue)
        timer.schedule(deadline: .now() + 600, repeating: 600)
        timer.setEventHandler { [weak self] in self?.save() }
        timer.resume()
        saveTimer = timer
    }

    private func fullScan() {
        index = SizeIndex(roots: roots, whole: whole)
        attachProgress()
        let started = Date()
        index.scanAll()
        dirty = true
        hostLog("scanned \(index.nodeCount) folders in \(String(format: "%.1f", Date().timeIntervalSince(started))) s")
        save()
    }

    private func attachProgress() {
        index.progress = { [weak self] count in
            DispatchQueue.main.async { self?.onProgress?(count) }
        }
    }

    private func markLive() {
        guard !live else { return }
        live = true
        DispatchQueue.main.async { self.onLive?() }
    }

    private func save() {
        guard dirty else { return }
        let data = index.snapshot(eventId: safeEventId, volume: volumeId)
        do {
            try FileManager.default.createDirectory(
                at: snapshotURL.deletingLastPathComponent(), withIntermediateDirectories: true)
            try data.write(to: snapshotURL, options: .atomic)
            dirty = false
        } catch {
            hostLog("could not save the index: \(error)")
        }
    }

    private func startStream(since: FSEventStreamEventId) {
        var context = FSEventStreamContext(
            version: 0, info: Unmanaged.passUnretained(self).toOpaque(), retain: nil, release: nil,
            copyDescription: nil)
        let callback: FSEventStreamCallback = { _, info, count, paths, flags, ids in
            guard let info else { return }
            let service = Unmanaged<IndexService>.fromOpaque(info).takeUnretainedValue()
            let list = Unmanaged<CFArray>.fromOpaque(paths).takeUnretainedValue() as? [String] ?? []
            var events: [(String, FSEventStreamEventFlags, FSEventStreamEventId)] = []
            for i in 0..<min(count, list.count) { events.append((list[i], flags[i], ids[i])) }
            service.receive(events)
        }
        let flags = FSEventStreamCreateFlags(kFSEventStreamCreateFlagUseCFTypes)
        guard
            let stream = FSEventStreamCreate(
                nil, callback, &context, roots as CFArray, since, 5.0, flags)
        else {
            hostLog("could not watch the roots; growth will not update")
            return
        }
        FSEventStreamSetDispatchQueue(stream, eventQueue)
        FSEventStreamStart(stream)
        self.stream = stream
    }

    private func receive(_ events: [(String, FSEventStreamEventFlags, FSEventStreamEventId)]) {
        let historyFlag = FSEventStreamEventFlags(kFSEventStreamEventFlagHistoryDone)
        inboxLock.lock()
        for event in events {
            if event.1 & historyFlag != 0 {
                inboxHistoryDone = true
            } else {
                inbox.append(event)
            }
        }
        let schedule = !drainScheduled
        drainScheduled = true
        inboxLock.unlock()
        if schedule { queue.async { self.drain() } }
    }

    private func drain() {
        inboxLock.lock()
        let events = inbox
        let historyDone = inboxHistoryDone
        inbox = []
        inboxHistoryDone = false
        drainScheduled = false
        inboxLock.unlock()
        handle(events, historyDone: historyDone)
    }

    private func handle(_ events: [(String, FSEventStreamEventFlags, FSEventStreamEventId)], historyDone: Bool) {
        let rescanFlags = FSEventStreamEventFlags(
            kFSEventStreamEventFlagMustScanSubDirs | kFSEventStreamEventFlagRootChanged
                | kFSEventStreamEventFlagUserDropped | kFSEventStreamEventFlagKernelDropped)
        for (rawPath, flags, id) in events {
            if id > lastEventId { lastEventId = id }
            guard let (path, exact) = index.resolve(rawPath) else { continue }
            if flags & rescanFlags != 0 && exact {
                if pendingDeep[path] == nil {
                    pendingDeep[path] = id
                    if lastSlowLog["drop:" + path].map({ Date().timeIntervalSince($0) > 600 }) ?? true {
                        lastSlowLog["drop:" + path] = Date()
                        hostLog("macOS dropped events; rescanning \(path) (FSEvents flags 0x\(String(flags, radix: 16)))")
                    }
                }
            } else if pendingShallow[path] == nil {
                pendingShallow[path] = id
            }
            dirty = true
        }
        if historyDone {
            let count = pendingDeep.count + pendingShallow.count
            let started = Date()
            flush(force: true)
            hostLog(
                "caught up with changes: read \(count) changed folders in "
                    + String(format: "%.1f s", Date().timeIntervalSince(started)))
            markLive()
        } else if live {
            flush(force: false)
        }
    }

    private func flush(force: Bool) {
        let now = Date()
        if !force && nextFlush > now {
            scheduleFlush(at: nextFlush)
            return
        }
        let started = Date()
        for (path, _) in pendingDeep where force || nextRead[path].map({ $0 <= now }) ?? true {
            pendingDeep[path] = nil
            pendingShallow[path] = nil
            timedRefresh(path, recursive: true)
        }
        for (path, _) in pendingShallow where force || nextRead[path].map({ $0 <= now }) ?? true {
            pendingShallow[path] = nil
            timedRefresh(path, recursive: false)
        }
        let took = Date().timeIntervalSince(started)
        nextFlush = Date().addingTimeInterval(took * (1 / Self.readDuty - 1))
        let waiting = Array(pendingDeep.keys) + Array(pendingShallow.keys)
        if let earliest = waiting.compactMap({ nextRead[$0] }).min() {
            scheduleFlush(at: max(earliest, nextFlush))
        }
    }

    private func scheduleFlush(at time: Date) {
        guard !flushScheduled else { return }
        flushScheduled = true
        queue.asyncAfter(deadline: .now() + max(1, time.timeIntervalSinceNow)) { [weak self] in
            self?.flushScheduled = false
            self?.flush(force: false)
        }
    }

    private func timedRefresh(_ path: String, recursive: Bool) {
        let started = Date()
        index.refresh(path, recursive: recursive)
        let took = Date().timeIntervalSince(started)
        if took > 0.05 {
            nextRead[path] = Date().addingTimeInterval(took * (1 / Self.readDuty - 1))
            if took > 5, lastSlowLog[path].map({ Date().timeIntervalSince($0) > 3600 }) ?? true {
                lastSlowLog[path] = Date()
                hostLog(String(format: "slow folder: %.1f s to read %@; reading it at most every %.0f s", took, path, took / Self.readDuty))
            }
        } else {
            nextRead[path] = nil
        }
    }

    private var safeEventId: FSEventStreamEventId {
        inboxLock.lock()
        let unread = inbox.map(\.2).min()
        inboxLock.unlock()
        let oldest = (Array(pendingDeep.values) + Array(pendingShallow.values) + [unread].compactMap { $0 }).min()
        return oldest.map { $0 - 1 } ?? lastEventId
    }

    private static func volumeId(for path: String) -> String {
        guard let device = DirectoryReader.device(of: path), let uuid = FSEventsCopyUUIDForDevice(device) else {
            return ""
        }
        return CFUUIDCreateString(nil, uuid) as String
    }
}

func hostLog(_ message: String) {
    let stamp = ISO8601DateFormatter().string(from: Date())
    FileHandle.standardError.write(Data("\(stamp) \(message)\n".utf8))
}
