import AppKit
import FaberRuntime
import Foundation
import UserNotifications

/// macOS notifications delegate with queued delivery until permission resolves.
final class HostNotifier: NSObject, UNUserNotificationCenterDelegate {
    private let center: UNUserNotificationCenter?
    private(set) var allowed = true
    private var waiting: [(id: String, title: String, body: String, path: String?)]? = []
    var fallback: ((_ title: String, _ body: String) -> Void)?

    override init() {
        center = Bundle.main.bundleIdentifier == nil ? nil : UNUserNotificationCenter.current()
        super.init()
        guard let center else {
            allowed = false
            waiting = nil
            return
        }
        center.delegate = self
        center.requestAuthorization(options: [.alert, .sound]) { [weak self] granted, error in
            if !granted { hostLog("notifications not allowed: \(error.map { "\($0)" } ?? "declined")") }
            DispatchQueue.main.async {
                guard let self else { return }
                self.allowed = granted
                let queued = self.waiting ?? []
                self.waiting = nil
                for alert in queued { self.deliver(alert.id, alert.title, alert.body, alert.path) }
            }
        }
    }

    func post(id: String, title: String, body: String, reveal path: String? = nil) {
        hostLog("notify: \(title) — \(body)")
        if waiting != nil {
            waiting?.append((id, title, body, path))
        } else {
            deliver(id, title, body, path)
        }
    }

    private func deliver(_ id: String, _ title: String, _ body: String, _ path: String?) {
        guard let center, allowed else {
            fallback?(title, body)
            return
        }
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        if let path, !path.isEmpty { content.userInfo = ["path": path] }
        center.add(UNNotificationRequest(identifier: id, content: content, trigger: nil))
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter, willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .list, .sound])
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        if let path = response.notification.request.content.userInfo["path"] as? String, !path.isEmpty {
            DispatchQueue.main.async {
                NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: path)])
            }
        }
        completionHandler()
    }
}

/// Floating borderless HUD card near the top-right corner.
final class AlertPanel {
    enum Style {
        case critical
        case notice
    }

    var onClose: (() -> Void)?
    weak var above: AlertPanel?
    private let style: Style
    private let panel: NSPanel
    private let title = NSTextField(labelWithString: "")
    private let detail = NSTextField(wrappingLabelWithString: "")
    private var hideWork: DispatchWorkItem?

    init(style: Style) {
        self.style = style
        let tint: NSColor = style == .critical ? .systemRed : .systemOrange
        panel = NSPanel(
            contentRect: NSRect(x: 0, y: 0, width: 340, height: 96),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: true
        )
        panel.level = .statusBar
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = true
        panel.becomesKeyOnlyIfNeeded = true
        panel.hidesOnDeactivate = false

        let background = NSVisualEffectView()
        background.material = .hudWindow
        background.state = .active
        background.wantsLayer = true
        background.layer?.cornerRadius = 14
        background.layer?.masksToBounds = true
        background.layer?.borderWidth = 2
        background.layer?.borderColor = tint.cgColor
        panel.contentView = background

        let icon = NSImageView()
        let symbol = style == .critical ? "exclamationmark.octagon.fill" : "externaldrive.badge.exclamationmark"
        icon.image = NSImage(systemSymbolName: symbol, accessibilityDescription: "Alert")
        icon.symbolConfiguration = .init(pointSize: 24, weight: .semibold)
        icon.contentTintColor = tint
        title.font = .systemFont(ofSize: 14, weight: .semibold)
        detail.font = .systemFont(ofSize: 12)
        detail.textColor = .secondaryLabelColor
        detail.preferredMaxLayoutWidth = 240

        let close = NSButton()
        close.image = NSImage(systemSymbolName: "xmark.circle.fill", accessibilityDescription: "Dismiss")
        close.symbolConfiguration = .init(pointSize: 15, weight: .regular)
        close.contentTintColor = .secondaryLabelColor
        close.isBordered = false
        close.target = self
        close.action = #selector(closeClicked)
        close.toolTip = style == .critical ? "Dismiss until this clears and happens again" : "Dismiss"

        let text = NSStackView(views: [title, detail])
        text.orientation = .vertical
        text.alignment = .leading
        text.spacing = 3
        let row = NSStackView(views: [icon, text, close])
        row.orientation = .horizontal
        row.alignment = .top
        row.spacing = 12
        row.edgeInsets = NSEdgeInsets(top: 14, left: 14, bottom: 14, right: 12)
        row.translatesAutoresizingMaskIntoConstraints = false
        background.addSubview(row)
        NSLayoutConstraint.activate([
            row.leadingAnchor.constraint(equalTo: background.leadingAnchor),
            row.trailingAnchor.constraint(equalTo: background.trailingAnchor),
            row.topAnchor.constraint(equalTo: background.topAnchor),
            row.bottomAnchor.constraint(equalTo: background.bottomAnchor),
            background.widthAnchor.constraint(equalToConstant: 340),
        ])
    }

    var isVisible: Bool { panel.isVisible }

    func show(title: String, detail: String) {
        self.title.stringValue = title
        self.detail.stringValue = detail
        panel.contentView?.layoutSubtreeIfNeeded()
        if let fitting = panel.contentView?.fittingSize {
            panel.setContentSize(NSSize(width: 340, height: fitting.height))
        }
        place()
        if !panel.isVisible { panel.orderFrontRegardless() }
        hideWork?.cancel()
        if style == .notice {
            let work = DispatchWorkItem { [weak self] in self?.hide() }
            hideWork = work
            DispatchQueue.main.asyncAfter(deadline: .now() + 15, execute: work)
        }
    }

    func hide() {
        hideWork?.cancel()
        panel.orderOut(nil)
    }

    @objc private func closeClicked() {
        hide()
        onClose?()
    }

    private func place() {
        guard let screen = NSScreen.main else { return }
        let area = screen.visibleFrame
        let size = panel.frame.size
        var top = area.maxY - 12
        if let above, above.isVisible { top = above.panel.frame.minY - 10 }
        panel.setFrameOrigin(NSPoint(x: area.maxX - size.width - 16, y: top - size.height))
    }
}

/// Thin macOS platform host conforming to the compiler-generated `FaberHost` protocol.
/// Contains zero Diskwatch domain logic; every decision lives in `src/*.fab`.
final class AppleHost: NSObject, FaberHost, NSApplicationDelegate, NSMenuDelegate {
    private var appState: AppState?
    private var statusItem: NSStatusItem?
    private var statusMenu: NSMenu?
    private var notifier: HostNotifier?
    private var usageHud: AlertPanel?
    private var fullHud: AlertPanel?
    private var noticeHud: AlertPanel?
    private var indexService: IndexService?
    private var timer: Timer?
    private var termSource: DispatchSourceSignal?
    private let sampler = DispatchQueue(label: "com.ianzepp.diskwatch-faber.sampler", qos: .utility)

    // MARK: App lifecycle

    func applicationDidFinishLaunching(_ notification: Notification) {
        ensureGUI()
        do {
            let result = try FaberSermo.answer("@ianzepp/diskwatch:init")
            if let state = result as? AppState {
                self.appState = state
            }
        } catch {
            hostLog("dw:init failed: \(error)")
        }

        // Handle SIGTERM from launchctl cleanly by saving the index first.
        signal(SIGTERM, SIG_IGN)
        let source = DispatchSource.makeSignalSource(signal: SIGTERM, queue: .main)
        source.setEventHandler { [weak self] in
            if let st = self?.appState {
                _ = try? FaberSermo.answer("@ianzepp/diskwatch:will_terminate", opener: st)
            }
            exit(0)
        }
        source.resume()
        termSource = source
    }

    func applicationWillTerminate(_ notification: Notification) {
        if let st = appState {
            _ = try? FaberSermo.answer("@ianzepp/diskwatch:will_terminate", opener: st)
        }
    }

    private func ensureGUI() {
        if statusItem == nil {
            let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
            let menu = NSMenu()
            menu.autoenablesItems = false
            menu.delegate = self
            item.menu = menu
            statusItem = item
            statusMenu = menu
        }
        if usageHud == nil {
            let usage = AlertPanel(style: .critical)
            let full = AlertPanel(style: .critical)
            let notice = AlertPanel(style: .notice)
            full.above = usage
            notice.above = full
            usage.onClose = { [weak self] in
                guard let self, let st = self.appState else { return }
                _ = try? FaberSermo.answer("@ianzepp/diskwatch:hud_closed", opener: HudClosedMsg(st: st, slot: "usage"))
            }
            full.onClose = { [weak self] in
                guard let self, let st = self.appState else { return }
                _ = try? FaberSermo.answer("@ianzepp/diskwatch:hud_closed", opener: HudClosedMsg(st: st, slot: "full"))
            }
            usageHud = usage
            fullHud = full
            noticeHud = notice
        }
        if notifier == nil {
            let n = HostNotifier()
            n.fallback = { [weak self] title, body in
                self?.noticeHud?.show(title: title, detail: body)
            }
            notifier = n
        }
    }

    // MARK: NSMenuDelegate

    func menuNeedsUpdate(_ menu: NSMenu) {
        guard let st = appState else { return }
        _ = try? FaberSermo.answer("@ianzepp/diskwatch:menu_open", opener: st)
    }

    @objc private func handleMenuAction(_ sender: NSMenuItem) {
        guard let st = appState, let spec = sender.representedObject as? (String, String) else { return }
        _ = try? FaberSermo.answer(
            "@ianzepp/diskwatch:menu_action",
            opener: MenuActionMsg(st: st, action: spec.0, payload: spec.1)
        )
    }

    // MARK: FaberHost — OS / Foundation

    func apple_os_home_dir() throws -> String {
        NSHomeDirectory()
    }

    func apple_os_env(_ arg: String) throws -> [String] {
        if let value = ProcessInfo.processInfo.environment[arg] {
            return [value]
        }
        return []
    }

    func apple_os_now_secs() throws -> Double {
        Date().timeIntervalSince1970
    }

    func apple_os_log(_ arg: String) throws {
        hostLog(arg)
    }

    func apple_os_format_clock_time(_ arg: Double) throws -> String {
        Date(timeIntervalSince1970: arg).formatted(date: .omitted, time: .shortened)
    }

    // MARK: FaberHost — Filesystem & Volume

    func apple_fs_read_text(_ arg: String) throws -> [String] {
        guard FileManager.default.fileExists(atPath: arg),
              let content = try? String(contentsOfFile: arg, encoding: .utf8)
        else { return [] }
        return [content]
    }

    func apple_fs_resolve_path(_ arg: String) throws -> String {
        URL(fileURLWithPath: arg).resolvingSymlinksInPath().path
    }

    private func readVolumeSpaceRaw(_ path: String) -> [Int] {
        let keys: Set<URLResourceKey> = [.volumeTotalCapacityKey, .volumeAvailableCapacityForImportantUsageKey]
        guard let values = try? URL(fileURLWithPath: path).resourceValues(forKeys: keys),
              let total = values.volumeTotalCapacity,
              let available = values.volumeAvailableCapacityForImportantUsage
        else { return [] }
        let nowMs = Int(Date().timeIntervalSince1970 * 1000.0)
        return [nowMs, total, Int(available)]
    }

    func apple_fs_volume_space(_ arg: String) throws -> [Int] {
        readVolumeSpaceRaw(arg)
    }

    func apple_fs_request_volume_space(_ arg: String) throws {
        sampler.async { [weak self] in
            guard let self else { return }
            let raw = self.readVolumeSpaceRaw(arg)
            guard raw.count >= 3 else { return }
            let timeSecs = Double(raw[0]) / 1000.0
            let total = raw[1]
            let available = raw[2]
            DispatchQueue.main.async {
                guard let st = self.appState else { return }
                _ = try? FaberSermo.answer(
                    "@ianzepp/diskwatch:disk_sample",
                    opener: DiskSampleMsg(st: st, time: timeSecs, total: total, available: available)
                )
            }
        }
    }

    // MARK: FaberHost — App lifecycle & timers

    func apple_app_set_policy(_ arg: String) throws {
        switch arg {
        case "accessory": NSApp.setActivationPolicy(.accessory)
        case "prohibited": NSApp.setActivationPolicy(.prohibited)
        default: NSApp.setActivationPolicy(.regular)
        }
    }

    func apple_app_start_timer(_ arg: Double) throws {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: max(1.0, arg), repeats: true) { [weak self] _ in
            guard let self, let st = self.appState else { return }
            _ = try? FaberSermo.answer("@ianzepp/diskwatch:tick", opener: st)
        }
    }

    func apple_app_quit() throws {
        if let st = appState {
            _ = try? FaberSermo.answer("@ianzepp/diskwatch:will_terminate", opener: st)
        }
        NSApp.terminate(nil)
    }

    // MARK: FaberHost — Menubar & Workspace

    func apple_macos_menubar_set_button(_ arg: Apple.StatusButton) throws {
        ensureGUI()
        guard let button = statusItem?.button else { return }
        let color: NSColor? = switch arg.severity {
        case "critical": .systemRed
        case "warning": .systemOrange
        default: nil
        }

        if let image = NSImage(systemSymbolName: arg.symbol, accessibilityDescription: "Diskwatch") {
            let config = NSImage.SymbolConfiguration(pointSize: 13, weight: .regular)
            let styled = image.withSymbolConfiguration(config) ?? image
            styled.isTemplate = (color == nil)
            button.image = styled
            button.contentTintColor = color
        }

        var attrs: [NSAttributedString.Key: Any] = [
            .font: NSFont.monospacedDigitSystemFont(ofSize: 12, weight: .medium)
        ]
        if let color {
            attrs[.foregroundColor] = color
        }
        button.attributedTitle = NSAttributedString(string: arg.title, attributes: attrs)
        button.imagePosition = .imageLeading
    }

    func apple_macos_menubar_set_menu(_ arg: [Apple.MenuItem]) throws {
        ensureGUI()
        guard let menu = statusMenu else { return }
        menu.removeAllItems()
        for spec in arg {
            switch spec.kind {
            case "separator":
                menu.addItem(.separator())
            case "header":
                let item = NSMenuItem()
                item.attributedTitle = NSAttributedString(
                    string: spec.title,
                    attributes: [
                        .font: NSFont.systemFont(ofSize: 11, weight: .semibold),
                        .foregroundColor: NSColor.secondaryLabelColor,
                    ]
                )
                item.isEnabled = false
                menu.addItem(item)
            case "label":
                let item = NSMenuItem(title: spec.title, action: nil, keyEquivalent: "")
                item.isEnabled = false
                item.indentationLevel = spec.indent ? 1 : 0
                item.attributedTitle = NSAttributedString(
                    string: spec.title,
                    attributes: [
                        .font: NSFont.systemFont(ofSize: NSFont.menuFont(ofSize: 0).pointSize, weight: spec.bold ? .semibold : .regular),
                        .foregroundColor: NSColor.labelColor,
                    ]
                )
                menu.addItem(item)
            case "reveal":
                let item = NSMenuItem(title: "", action: #selector(handleMenuAction(_:)), keyEquivalent: spec.key_equiv)
                item.target = self
                item.representedObject = (spec.action, spec.payload)
                item.indentationLevel = spec.indent ? 1 : 0
                item.toolTip = spec.tooltip.isEmpty ? nil : spec.tooltip
                item.isEnabled = spec.enabled
                let padded = spec.amount.padding(toLength: 10, withPad: " ", startingAt: 0)
                let text = NSMutableAttributedString(
                    string: padded,
                    attributes: [.font: NSFont.monospacedDigitSystemFont(ofSize: 13, weight: .medium)]
                )
                text.append(NSAttributedString(string: spec.title + spec.suffix, attributes: [.font: NSFont.menuFont(ofSize: 0)]))
                item.attributedTitle = text
                menu.addItem(item)
            default:
                let item = NSMenuItem(title: spec.title, action: #selector(handleMenuAction(_:)), keyEquivalent: spec.key_equiv)
                item.target = self
                item.representedObject = (spec.action, spec.payload)
                item.indentationLevel = spec.indent ? 1 : 0
                item.toolTip = spec.tooltip.isEmpty ? nil : spec.tooltip
                item.isEnabled = spec.enabled
                menu.addItem(item)
            }
        }
    }

    func apple_macos_workspace_reveal(_ arg: String) throws {
        NSWorkspace.shared.activateFileViewerSelecting([URL(fileURLWithPath: arg)])
    }

    func apple_macos_workspace_open_url(_ arg: String) throws {
        if let url = URL(string: arg) {
            NSWorkspace.shared.open(url)
        }
    }

    // MARK: FaberHost — Notifications & HUD

    func apple_notify_post(_ arg: Apple.NotifyReq) throws {
        ensureGUI()
        let path: String? = arg.reveal_path.isEmpty ? nil : arg.reveal_path
        notifier?.post(id: arg.id, title: arg.title, body: arg.body, reveal: path)
    }

    func apple_notify_is_allowed() throws -> Bool {
        notifier?.allowed ?? true
    }

    func apple_macos_hud_show(_ arg: Apple.HudShow) throws {
        ensureGUI()
        switch arg.slot {
        case "usage": usageHud?.show(title: arg.title, detail: arg.detail)
        case "full": fullHud?.show(title: arg.title, detail: arg.detail)
        default: noticeHud?.show(title: arg.title, detail: arg.detail)
        }
    }

    func apple_macos_hud_hide(_ arg: String) throws {
        switch arg {
        case "usage": usageHud?.hide()
        case "full": fullHud?.hide()
        default: noticeHud?.hide()
        }
    }

    // MARK: FaberHost — Background Directory Size Index

    func apple_macos_index_start(_ arg: Apple.IndexInit) throws {
        let support = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let snapName = arg.snapshot_name.isEmpty ? "index.bin" : arg.snapshot_name
        let snapURL = support.appendingPathComponent("DiskwatchFaber/\(snapName)")
        let service = IndexService(roots: arg.roots, whole: arg.whole, snapshotURL: snapURL)
        service.onProgress = { [weak self] count in
            guard let self, let st = self.appState else { return }
            _ = try? FaberSermo.answer("@ianzepp/diskwatch:index_progress", opener: ProgressMsg(st: st, folders: count))
        }
        service.onLive = { [weak self] in
            guard let self, let st = self.appState else { return }
            _ = try? FaberSermo.answer("@ianzepp/diskwatch:tick", opener: st)
        }
        service.start()
        indexService = service
    }

    func apple_macos_index_request_report() throws {
        indexService?.report { [weak self] report in
            guard let self, let st = self.appState else { return }
            _ = try? FaberSermo.answer(
                "@ianzepp/diskwatch:index_report",
                opener: IndexReportMsg(st: st, rows: report.encodeRows())
            )
        }
    }

    func apple_macos_index_scan_sync(_ arg: Apple.IndexInit) throws -> [String] {
        IndexService.scanSync(roots: arg.roots, whole: arg.whole).encodeRows()
    }

    func apple_macos_index_rescan() throws {
        indexService?.rescan()
    }

    func apple_macos_index_save_now() throws {
        indexService?.saveNow()
    }
}
