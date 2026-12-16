enum Apple {
    class VolumeSpace: CustomStringConvertible, Equatable {
        var time: Double
        var total: Int
        var available: Int

        init(time p_time: Double, total p_total: Int, available p_available: Int) {
            self.time = p_time
            self.total = p_total
            self.available = p_available
        }

        var description: String { return "VolumeSpace { time = \(faberFractus64(self.time)), total = \(String(describing: self.total)), available = \(String(describing: self.available)) }" }
        static func == (lhs: VolumeSpace, rhs: VolumeSpace) -> Bool { return lhs.time == rhs.time && lhs.total == rhs.total && lhs.available == rhs.available }
    }

    class StatusButton: CustomStringConvertible, Equatable {
        var symbol: String
        var title: String
        var severity: String

        init(symbol p_symbol: String, title p_title: String, severity p_severity: String) {
            self.symbol = p_symbol
            self.title = p_title
            self.severity = p_severity
        }

        var description: String { return "StatusButton { symbol = \(String(reflecting: self.symbol)), title = \(String(reflecting: self.title)), severity = \(String(reflecting: self.severity)) }" }
        static func == (lhs: StatusButton, rhs: StatusButton) -> Bool { return lhs.symbol == rhs.symbol && lhs.title == rhs.title && lhs.severity == rhs.severity }
    }

    class MenuItem: CustomStringConvertible, Equatable {
        var kind: String
        var title: String
        var amount: String
        var suffix: String
        var action: String
        var payload: String
        var tooltip: String
        var key_equiv: String
        var bold: Bool
        var indent: Bool
        var enabled: Bool

        init(kind p_kind: String, title p_title: String, amount p_amount: String, suffix p_suffix: String, action p_action: String, payload p_payload: String, tooltip p_tooltip: String, key_equiv p_key_equiv: String, bold p_bold: Bool, indent p_indent: Bool, enabled p_enabled: Bool) {
            self.kind = p_kind
            self.title = p_title
            self.amount = p_amount
            self.suffix = p_suffix
            self.action = p_action
            self.payload = p_payload
            self.tooltip = p_tooltip
            self.key_equiv = p_key_equiv
            self.bold = p_bold
            self.indent = p_indent
            self.enabled = p_enabled
        }

        var description: String { return "MenuItem { kind = \(String(reflecting: self.kind)), title = \(String(reflecting: self.title)), amount = \(String(reflecting: self.amount)), suffix = \(String(reflecting: self.suffix)), action = \(String(reflecting: self.action)), payload = \(String(reflecting: self.payload)), tooltip = \(String(reflecting: self.tooltip)), key_equiv = \(String(reflecting: self.key_equiv)), bold = \((self.bold ? "true" : "false")), indent = \((self.indent ? "true" : "false")), enabled = \((self.enabled ? "true" : "false")) }" }
        static func == (lhs: MenuItem, rhs: MenuItem) -> Bool { return lhs.kind == rhs.kind && lhs.title == rhs.title && lhs.amount == rhs.amount && lhs.suffix == rhs.suffix && lhs.action == rhs.action && lhs.payload == rhs.payload && lhs.tooltip == rhs.tooltip && lhs.key_equiv == rhs.key_equiv && lhs.bold == rhs.bold && lhs.indent == rhs.indent && lhs.enabled == rhs.enabled }
    }

    class NotifyReq: CustomStringConvertible, Equatable {
        var id: String
        var title: String
        var body: String
        var reveal_path: String

        init(id p_id: String, title p_title: String, body p_body: String, reveal_path p_reveal_path: String) {
            self.id = p_id
            self.title = p_title
            self.body = p_body
            self.reveal_path = p_reveal_path
        }

        var description: String { return "NotifyReq { id = \(String(reflecting: self.id)), title = \(String(reflecting: self.title)), body = \(String(reflecting: self.body)), reveal_path = \(String(reflecting: self.reveal_path)) }" }
        static func == (lhs: NotifyReq, rhs: NotifyReq) -> Bool { return lhs.id == rhs.id && lhs.title == rhs.title && lhs.body == rhs.body && lhs.reveal_path == rhs.reveal_path }
    }

    class HudShow: CustomStringConvertible, Equatable {
        var slot: String
        var title: String
        var detail: String

        init(slot p_slot: String, title p_title: String, detail p_detail: String) {
            self.slot = p_slot
            self.title = p_title
            self.detail = p_detail
        }

        var description: String { return "HudShow { slot = \(String(reflecting: self.slot)), title = \(String(reflecting: self.title)), detail = \(String(reflecting: self.detail)) }" }
        static func == (lhs: HudShow, rhs: HudShow) -> Bool { return lhs.slot == rhs.slot && lhs.title == rhs.title && lhs.detail == rhs.detail }
    }

    class IndexInit: CustomStringConvertible, Equatable {
        var roots: [String]
        var whole: [String]
        var snapshot_name: String

        init(roots p_roots: [String], whole p_whole: [String], snapshot_name p_snapshot_name: String) {
            self.roots = p_roots
            self.whole = p_whole
            self.snapshot_name = p_snapshot_name
        }

        var description: String { return "IndexInit { roots = \(("[" + self.roots.map { String(reflecting: $0) }.joined(separator: ", ") + "]")), whole = \(("[" + self.whole.map { String(reflecting: $0) }.joined(separator: ", ") + "]")), snapshot_name = \(String(reflecting: self.snapshot_name)) }" }
        static func == (lhs: IndexInit, rhs: IndexInit) -> Bool { return lhs.roots == rhs.roots && lhs.whole == rhs.whole && lhs.snapshot_name == rhs.snapshot_name }
    }

    class UnitRow: CustomStringConvertible, Equatable {
        var path: String
        var kind: String
        var bytes: Int
        var newest: Double

        init(path p_path: String, kind p_kind: String, bytes p_bytes: Int, newest p_newest: Double) {
            self.path = p_path
            self.kind = p_kind
            self.bytes = p_bytes
            self.newest = p_newest
        }

        var description: String { return "UnitRow { path = \(String(reflecting: self.path)), kind = \(String(reflecting: self.kind)), bytes = \(String(describing: self.bytes)), newest = \(faberFractus64(self.newest)) }" }
        static func == (lhs: UnitRow, rhs: UnitRow) -> Bool { return lhs.path == rhs.path && lhs.kind == rhs.kind && lhs.bytes == rhs.bytes && lhs.newest == rhs.newest }
    }

    class RootStatus: CustomStringConvertible, Equatable {
        var root: String
        var state: String

        init(root p_root: String, state p_state: String) {
            self.root = p_root
            self.state = p_state
        }

        var description: String { return "RootStatus { root = \(String(reflecting: self.root)), state = \(String(reflecting: self.state)) }" }
        static func == (lhs: RootStatus, rhs: RootStatus) -> Bool { return lhs.root == rhs.root && lhs.state == rhs.state }
    }

    class IndexSnapshot: CustomStringConvertible, Equatable {
        var live: Bool
        var folders: Int
        var _fabbox_units: FaberRef<[UnitRow]>
        var units: [UnitRow] { get { _fabbox_units.value } set { _fabbox_units.value = newValue } }
        var _fabbox_root_states: FaberRef<[RootStatus]>
        var root_states: [RootStatus] { get { _fabbox_root_states.value } set { _fabbox_root_states.value = newValue } }

        init(live p_live: Bool, folders p_folders: Int, units p_units: FaberRef<[UnitRow]>, root_states p_root_states: FaberRef<[RootStatus]>) {
            self.live = p_live
            self.folders = p_folders
            self._fabbox_units = p_units
            self._fabbox_root_states = p_root_states
        }

        convenience init(live p_live: Bool, folders p_folders: Int, units p_units: [UnitRow], root_states p_root_states: [RootStatus]) {
            self.init(live: p_live, folders: p_folders, units: FaberRef(p_units), root_states: FaberRef(p_root_states))
        }

        var description: String { return "IndexSnapshot { live = \((self.live ? "true" : "false")), folders = \(String(describing: self.folders)), units = \(("[" + self.units.map { String(describing: $0) }.joined(separator: ", ") + "]")), root_states = \(("[" + self.root_states.map { String(describing: $0) }.joined(separator: ", ") + "]")) }" }
        static func == (lhs: IndexSnapshot, rhs: IndexSnapshot) -> Bool { return lhs.live == rhs.live && lhs.folders == rhs.folders && lhs.units == rhs.units && lhs.root_states == rhs.root_states }
    }


























    static func home_dir() -> String {
        return ((try? (FaberSermo.open("@faberlang/apple:os/home_dir")).readText()) ?? (""))
    }

    static func env(_ p_name: String) -> String? {
        let l_box: [String] = ((try? (FaberSermo.open("@faberlang/apple:os/env", opener: p_name)).readValue([String].self)) ?? ([]))
        return ({ () -> String? in let _fabrecv = l_box; let _fabidx = 0; return _fabrecv.indices.contains(_fabidx) ? _fabrecv[_fabidx] : nil })()
    }

    static func now_secs() -> Double {
        return ((try? (FaberSermo.open("@faberlang/apple:os/now_secs")).readFloat()) ?? (0.0))
    }

    static func log(_ p_msg: String) {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:os/log", opener: p_msg)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func format_clock_time(_ p_epoch_secs: Double) -> String {
        return ((try? (FaberSermo.open("@faberlang/apple:os/format_clock_time", opener: p_epoch_secs)).readText()) ?? (""))
    }

    static func read_text(_ p_path: String) -> String? {
        let l_box: [String] = ((try? (FaberSermo.open("@faberlang/apple:fs/read_text", opener: p_path)).readValue([String].self)) ?? ([]))
        return ({ () -> String? in let _fabrecv = l_box; let _fabidx = 0; return _fabrecv.indices.contains(_fabidx) ? _fabrecv[_fabidx] : nil })()
    }

    static func resolve_path(_ p_path: String) -> String {
        return ((try? (FaberSermo.open("@faberlang/apple:fs/resolve_path", opener: p_path)).readText()) ?? (p_path))
    }

    static func volume_space(_ p_path: String) -> VolumeSpace? {
        let l_raw: [Int] = ((try? (FaberSermo.open("@faberlang/apple:fs/volume_space", opener: p_path)).readValue([Int].self)) ?? ([]))
        if (l_raw.count < 3) {
            return nil
        }

        let l_t: Double = Double((Double(l_raw[faberChecked: 0]) / 1000.0))
        return VolumeSpace(time: l_t, total: l_raw[faberChecked: 1], available: l_raw[faberChecked: 2])
    }

    static func request_volume_space(_ p_path: String) {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:fs/request_volume_space", opener: p_path)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func set_policy(_ p_policy: String) {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:app/set_policy", opener: p_policy)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func start_timer(_ p_interval_secs: Double) {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:app/start_timer", opener: p_interval_secs)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func quit() {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:app/quit")).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func set_button(_ p_symbol: String, _ p_title: String, _ p_severity: String) {
        let l_btn: StatusButton = StatusButton(symbol: p_symbol, title: p_title, severity: p_severity)
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/menubar/set_button", opener: l_btn)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func set_menu(_ p_items: [MenuItem]) {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/menubar/set_menu", opener: p_items)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func reveal(_ p_path: String) {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/workspace/reveal", opener: p_path)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func open_url(_ p_url: String) {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/workspace/open_url", opener: p_url)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func notify_post(_ p_id: String, _ p_title: String, _ p_body: String, _ p_reveal_path: String) {
        let l_req: NotifyReq = NotifyReq(id: p_id, title: p_title, body: p_body, reveal_path: p_reveal_path)
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:notify/post", opener: l_req)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func notify_allowed() -> Bool {
        return ((try? (FaberSermo.open("@faberlang/apple:notify/is_allowed")).readBool()) ?? (false))
    }

    static func hud_show(_ p_slot: String, _ p_title: String, _ p_detail: String) {
        let l_req: HudShow = HudShow(slot: p_slot, title: p_title, detail: p_detail)
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/hud/show", opener: l_req)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func hud_hide(_ p_slot: String) {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/hud/hide", opener: p_slot)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func index_start(_ p_roots: [String], _ p_whole: [String], _ p_snapshot_name: String) {
        let l_req: IndexInit = IndexInit(roots: p_roots, whole: p_whole, snapshot_name: p_snapshot_name)
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/index/start", opener: l_req)).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func index_request_report() {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/index/request_report")).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func decode_index_snapshot(_ p_rows: [String]) -> IndexSnapshot {
        var l_live: Bool = false
        var l_folders: Int = 0
        var _fabbox_l_units: FaberRef<[UnitRow]> = FaberRef([])
        var l_units: [UnitRow] { get { _fabbox_l_units.value } set { _fabbox_l_units.value = newValue } }
        var _fabbox_l_root_states: FaberRef<[RootStatus]> = FaberRef([])
        var l_root_states: [RootStatus] { get { _fabbox_l_root_states.value } set { _fabbox_l_root_states.value = newValue } }
        for l_row in p_rows {
            let l_parts: [String] = { (s: String, d: String) -> [String] in let hs = Array(s.unicodeScalars); let ds = Array(d.unicodeScalars); var out: [String] = []; if ds.isEmpty { out.append(""); for c in hs { out.append(String(c)) }; out.append(""); return out }; var cur = String.UnicodeScalarView(); var i = 0; while i < hs.count { if hs[i...].starts(with: ds) { out.append(String(cur)); cur = String.UnicodeScalarView(); i += ds.count } else { cur.append(hs[i]); i += 1 } }; out.append(String(cur)); return out }(l_row, "\t")
            if (l_parts.count == 0) {
                continue
            }

            let l_tag: String = l_parts[faberChecked: 0]
            if ((l_tag == "H") && (l_parts.count >= 3)) {
                l_live = (l_parts[faberChecked: 1] == "1")
                l_folders = Int(String(describing: l_parts[faberChecked: 2])) ?? 0
            } else if ((l_tag == "R") && (l_parts.count >= 3)) {
                l_root_states.append(RootStatus(root: l_parts[faberChecked: 2], state: l_parts[faberChecked: 1]))
            } else if ((l_tag == "U") && (l_parts.count >= 5)) {
                let l_bytes: Int = Int(String(describing: l_parts[faberChecked: 2])) ?? 0
                let l_newest_ms: Int = Int(String(describing: l_parts[faberChecked: 3])) ?? 0
                let l_newest: Double = Double((Double(l_newest_ms) / 1000.0))
                l_units.append(UnitRow(path: l_parts[faberChecked: 4], kind: l_parts[faberChecked: 1], bytes: l_bytes, newest: l_newest))
            }

        }

        return IndexSnapshot(live: l_live, folders: l_folders, units: _fabbox_l_units, root_states: _fabbox_l_root_states)
    }

    static func index_scan_sync(_ p_roots: [String], _ p_whole: [String], _ p_snapshot_name: String) -> IndexSnapshot {
        let l_req: IndexInit = IndexInit(roots: p_roots, whole: p_whole, snapshot_name: p_snapshot_name)
        let l_rows: [String] = ((try? (FaberSermo.open("@faberlang/apple:macos/index/scan_sync", opener: l_req)).readValue([String].self)) ?? ([]))
        return decode_index_snapshot(l_rows)
    }

    static func index_rescan() {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/index/rescan")).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func index_save_now() {
        do {
            repeat {
                return try (FaberSermo.open("@faberlang/apple:macos/index/save_now")).readVoid()
            } while true

        } catch {
            let l_err = FaberRuntimeError.unwrap(error, as: FaberValor.self)
        }
    }

    static func menu_separator() -> MenuItem {
        return MenuItem(kind: "separator", title: "", amount: "", suffix: "", action: "", payload: "", tooltip: "", key_equiv: "", bold: false, indent: false, enabled: false)
    }

    static func menu_header(_ p_title: String) -> MenuItem {
        return MenuItem(kind: "header", title: p_title, amount: "", suffix: "", action: "", payload: "", tooltip: "", key_equiv: "", bold: false, indent: false, enabled: false)
    }

    static func menu_label(_ p_title: String, _ p_bold: Bool, _ p_indent: Bool) -> MenuItem {
        return MenuItem(kind: "label", title: p_title, amount: "", suffix: "", action: "", payload: "", tooltip: "", key_equiv: "", bold: (false || p_bold), indent: p_indent, enabled: false)
    }

    static func menu_action(_ p_title: String, _ p_action: String, _ p_payload: String, _ p_tooltip: String, _ p_key_equiv: String, _ p_enabled: Bool) -> MenuItem {
        return MenuItem(kind: "action", title: p_title, amount: "", suffix: "", action: p_action, payload: p_payload, tooltip: p_tooltip, key_equiv: p_key_equiv, bold: false, indent: false, enabled: p_enabled)
    }

    static func menu_reveal(_ p_amount: String, _ p_title: String, _ p_suffix: String, _ p_path: String) -> MenuItem {
        return MenuItem(kind: "reveal", title: p_title, amount: p_amount, suffix: p_suffix, action: "reveal", payload: p_path, tooltip: p_path, key_equiv: "", bold: false, indent: true, enabled: true)
    }

    enum ConversioFault {
        case Failed(from: String, to: String)
        case OutOfRange(from: String, to: String)
    }






}

extension Apple.ConversioFault: CustomStringConvertible {
    var description: String {
        switch self {
        case .Failed(let f0, let f1): return "ConversioFault.Failed { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        case .OutOfRange(let f0, let f1): return "ConversioFault.OutOfRange { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        }
    }
}

extension Apple.ConversioFault: Hashable {}

enum Config {
    static let GIGABYTE: Int = 1000000000

    class GrowthRule: CustomStringConvertible, Equatable {
        var window: Double
        var bytes: Int

        init(window p_window: Double, bytes p_bytes: Int) {
            self.window = p_window
            self.bytes = p_bytes
        }

        var description: String { return "GrowthRule { window = \(faberFractus64(self.window)), bytes = \(String(describing: self.bytes)) }" }
        static func == (lhs: GrowthRule, rhs: GrowthRule) -> Bool { return lhs.window == rhs.window && lhs.bytes == rhs.bytes }
    }

    class DiskwatchConfig: CustomStringConvertible, Equatable {
        var volume: String
        var sample_interval: Double
        var _fabbox_warn_percents: FaberRef<[Double]>
        var warn_percents: [Double] { get { _fabbox_warn_percents.value } set { _fabbox_warn_percents.value = newValue } }
        var critical_percent: Double
        var rearm_margin: Double
        var full_warn: Double
        var full_critical: Double
        var _fabbox_roots: FaberRef<[String]>
        var roots: [String] { get { _fabbox_roots.value } set { _fabbox_roots.value = newValue } }
        var _fabbox_whole: FaberRef<[String]>
        var whole: [String] { get { _fabbox_whole.value } set { _fabbox_whole.value = newValue } }
        var growth_rules: [GrowthRule]
        var idle_age: Double
        var idle_count: Int

        init(volume p_volume: String, sample_interval p_sample_interval: Double, warn_percents p_warn_percents: FaberRef<[Double]>, critical_percent p_critical_percent: Double, rearm_margin p_rearm_margin: Double, full_warn p_full_warn: Double, full_critical p_full_critical: Double, roots p_roots: FaberRef<[String]>, whole p_whole: FaberRef<[String]>, growth_rules p_growth_rules: [GrowthRule], idle_age p_idle_age: Double, idle_count p_idle_count: Int) {
            self.volume = p_volume
            self.sample_interval = p_sample_interval
            self._fabbox_warn_percents = p_warn_percents
            self.critical_percent = p_critical_percent
            self.rearm_margin = p_rearm_margin
            self.full_warn = p_full_warn
            self.full_critical = p_full_critical
            self._fabbox_roots = p_roots
            self._fabbox_whole = p_whole
            self.growth_rules = p_growth_rules
            self.idle_age = p_idle_age
            self.idle_count = p_idle_count
        }

        convenience init(volume p_volume: String, sample_interval p_sample_interval: Double, warn_percents p_warn_percents: [Double], critical_percent p_critical_percent: Double, rearm_margin p_rearm_margin: Double, full_warn p_full_warn: Double, full_critical p_full_critical: Double, roots p_roots: [String], whole p_whole: [String], growth_rules p_growth_rules: [GrowthRule], idle_age p_idle_age: Double, idle_count p_idle_count: Int) {
            self.init(volume: p_volume, sample_interval: p_sample_interval, warn_percents: FaberRef(p_warn_percents), critical_percent: p_critical_percent, rearm_margin: p_rearm_margin, full_warn: p_full_warn, full_critical: p_full_critical, roots: FaberRef(p_roots), whole: FaberRef(p_whole), growth_rules: p_growth_rules, idle_age: p_idle_age, idle_count: p_idle_count)
        }

        var description: String { return "DiskwatchConfig { volume = \(String(reflecting: self.volume)), sample_interval = \(faberFractus64(self.sample_interval)), warn_percents = \(("[" + self.warn_percents.map { faberFractus64($0) }.joined(separator: ", ") + "]")), critical_percent = \(faberFractus64(self.critical_percent)), rearm_margin = \(faberFractus64(self.rearm_margin)), full_warn = \(faberFractus64(self.full_warn)), full_critical = \(faberFractus64(self.full_critical)), roots = \(("[" + self.roots.map { String(reflecting: $0) }.joined(separator: ", ") + "]")), whole = \(("[" + self.whole.map { String(reflecting: $0) }.joined(separator: ", ") + "]")), growth_rules = \(("[" + self.growth_rules.map { String(describing: $0) }.joined(separator: ", ") + "]")), idle_age = \(faberFractus64(self.idle_age)), idle_count = \(String(describing: self.idle_count)) }" }
        static func == (lhs: DiskwatchConfig, rhs: DiskwatchConfig) -> Bool { return lhs.volume == rhs.volume && lhs.sample_interval == rhs.sample_interval && lhs.warn_percents == rhs.warn_percents && lhs.critical_percent == rhs.critical_percent && lhs.rearm_margin == rhs.rearm_margin && lhs.full_warn == rhs.full_warn && lhs.full_critical == rhs.full_critical && lhs.roots == rhs.roots && lhs.whole == rhs.whole && lhs.growth_rules == rhs.growth_rules && lhs.idle_age == rhs.idle_age && lhs.idle_count == rhs.idle_count }
    }

    class ConfigLoadResult: CustomStringConvertible, Equatable {
        var config: DiskwatchConfig
        var problem: String?

        init(config p_config: DiskwatchConfig, problem p_problem: String?) {
            self.config = p_config
            self.problem = p_problem
        }

        var description: String { return "ConfigLoadResult { config = \(String(describing: self.config)), problem = \((self.problem.map { String(reflecting: $0) } ?? "none")) }" }
        static func == (lhs: ConfigLoadResult, rhs: ConfigLoadResult) -> Bool { return lhs.config == rhs.config && lhs.problem == rhs.problem }
    }

    static func defaults(_ p_home: String) -> DiskwatchConfig {
        return DiskwatchConfig(volume: "/", sample_interval: 30.0, warn_percents: FaberRef([80.0, 85.0, 90.0]), critical_percent: 95.0, rearm_margin: 2.0, full_warn: 3600.0, full_critical: 900.0, roots: FaberRef([(p_home + "/work"), (p_home + "/repos"), (p_home + "/.cargo"), (p_home + "/.Trash")]), whole: FaberRef([(p_home + "/.Trash"), (p_home + "/.cargo/registry"), (p_home + "/.cargo/git")]), growth_rules: [GrowthRule(window: 300.0, bytes: faberXMulIntStore(5, GIGABYTE, "field `bytes`", "")), GrowthRule(window: 3600.0, bytes: faberXMulIntStore(20, GIGABYTE, "field `bytes`", ""))], idle_age: (7.0 * 86400.0), idle_count: 5)
    }

    static func path_contains(_ p_root: String, _ p_path: String) -> Bool {
        if (p_path == p_root) {
            return true
        }

        let l_prefix: String = if p_root.unicodeScalars.reversed().starts(with: "/".unicodeScalars.reversed()) {
            p_root
        } else {
            (p_root + "/")
        }

        return p_path.unicodeScalars.starts(with: l_prefix.unicodeScalars)
    }

    static func expand_path(_ p_raw: String, _ p_home: String) -> String {
        var l_result: String = p_raw
        if (l_result == "~") {
            l_result = p_home
        } else if l_result.unicodeScalars.starts(with: "~/".unicodeScalars) {
            l_result = (p_home + ({ let _fabrecv = l_result; let _fablo = 1; let _fabend = l_result.unicodeScalars.count; let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })())
        }

        while true {
            if !((l_result.unicodeScalars.count > 1) && l_result.unicodeScalars.reversed().starts(with: "/".unicodeScalars.reversed())) {
                break
            }

            l_result = ({ let _fabrecv = l_result; let _fablo = 0; let _fabend = faberXStore(faberXSubWide(Int128(l_result.unicodeScalars.count), 1), Int128.self, "i128", "expression result", ""); let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })()
        }

        return l_result
    }

    static func is_ident_char(_ p_ch: Unicode.Scalar) -> Bool {
        return (((((p_ch >= Unicode.Scalar(UInt32(0x61))!) && (p_ch <= Unicode.Scalar(UInt32(0x7a))!)) || ((p_ch >= Unicode.Scalar(UInt32(0x41))!) && (p_ch <= Unicode.Scalar(UInt32(0x5a))!))) || ((p_ch >= Unicode.Scalar(UInt32(0x30))!) && (p_ch <= Unicode.Scalar(UInt32(0x39))!))) || (p_ch == Unicode.Scalar(UInt32(0x5f))!))
    }

    static func is_valid_ident(_ p_s: String) -> Bool {
        if (p_s.unicodeScalars.count == 0) {
            return false
        }

        for l_ch in (p_s).unicodeScalars {
            if !is_ident_char(l_ch) {
                return false
            }

        }

        return true
    }

    static func strip_comment(_ p_line: String) -> String {
        var l_in_string: Bool = false
        var l_escaped: Bool = false
        var l_cut: Int = p_line.unicodeScalars.count
        var l_idx: Int = 0
        for l_ch in (p_line).unicodeScalars {
            if l_escaped {
                l_escaped = false
            } else if (l_in_string && (l_ch == Unicode.Scalar(UInt32(0x5c))!)) {
                l_escaped = true
            } else if (l_ch == Unicode.Scalar(UInt32(0x22))!) {
                l_in_string = !l_in_string
            } else if ((l_ch == Unicode.Scalar(UInt32(0x23))!) && !l_in_string) {
                l_cut = l_idx
                break
            }

            l_idx = faberXAddIntStore(l_idx, 1, "assignment to `idx`", "")
        }

        return ({ let _fabrecv = p_line; let _fablo = 0; let _fabend = l_cut; let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })()
    }

    static func unquote_string(_ p_raw: String, _ p_line_no: Int) throws -> String {
        let l_trimmed: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(p_raw)
        if (((l_trimmed.unicodeScalars.count < 2) || !l_trimmed.unicodeScalars.starts(with: "\"".unicodeScalars)) || !l_trimmed.unicodeScalars.reversed().starts(with: "\"".unicodeScalars.reversed())) {
            throw FaberRuntimeError.error("line \(p_line_no): expected quoted string")
        }

        let l_inner: String = ({ let _fabrecv = l_trimmed; let _fablo = 1; let _fabend = faberXStore(faberXSubWide(Int128(l_trimmed.unicodeScalars.count), 1), Int128.self, "i128", "expression result", ""); let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })()
        var l_out: String = ""
        var l_escaped: Bool = false
        for l_ch in (l_inner).unicodeScalars {
            if l_escaped {
                l_escaped = false
                if (l_ch == Unicode.Scalar(UInt32(0x22))!) {
                    l_out = (l_out + "\"")
                } else if (l_ch == Unicode.Scalar(UInt32(0x5c))!) {
                    l_out = (l_out + "\\")
                } else if (l_ch == Unicode.Scalar(UInt32(0x6e))!) {
                    l_out = (l_out + "\n")
                } else if (l_ch == Unicode.Scalar(UInt32(0x74))!) {
                    l_out = (l_out + "\t")
                } else {
                    throw FaberRuntimeError.error("line \(p_line_no): unsupported escape \\\(l_ch)")
                }

            } else if (l_ch == Unicode.Scalar(UInt32(0x5c))!) {
                l_escaped = true
            } else if (l_ch == Unicode.Scalar(UInt32(0x22))!) {
                throw FaberRuntimeError.error("line \(p_line_no): unexpected quote inside string")
            } else {
                l_out = (l_out + "\(l_ch)")
            }

        }

        if l_escaped {
            throw FaberRuntimeError.error("line \(p_line_no): unclosed string escape")
        }

        return l_out
    }

    static func split_array_elements(_ p_raw: String, _ p_line_no: Int) throws -> [String] {
        let l_trimmed: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(p_raw)
        if (((l_trimmed.unicodeScalars.count < 2) || !l_trimmed.unicodeScalars.starts(with: "[".unicodeScalars)) || !l_trimmed.unicodeScalars.reversed().starts(with: "]".unicodeScalars.reversed())) {
            throw FaberRuntimeError.error("line \(p_line_no): expected array")
        }

        let l_inner: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(({ let _fabrecv = l_trimmed; let _fablo = 1; let _fabend = faberXStore(faberXSubWide(Int128(l_trimmed.unicodeScalars.count), 1), Int128.self, "i128", "expression result", ""); let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })())
        if (l_inner.unicodeScalars.count == 0) {
            return []
        }

        var l_items: [String] = []
        var l_current: String = ""
        var l_in_string: Bool = false
        var l_escaped: Bool = false
        for l_ch in (l_inner).unicodeScalars {
            if l_escaped {
                l_escaped = false
                l_current = (l_current + "\(l_ch)")
            } else if (l_in_string && (l_ch == Unicode.Scalar(UInt32(0x5c))!)) {
                l_escaped = true
                l_current = (l_current + "\\")
            } else if (l_ch == Unicode.Scalar(UInt32(0x22))!) {
                l_in_string = !l_in_string
                l_current = (l_current + "\"")
            } else if ((l_ch == Unicode.Scalar(UInt32(0x5b))!) && !l_in_string) {
                throw FaberRuntimeError.error("line \(p_line_no): nested arrays are not supported")
            } else if ((l_ch == Unicode.Scalar(UInt32(0x2c))!) && !l_in_string) {
                let l_piece: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(l_current)
                if (l_piece.unicodeScalars.count > 0) {
                    l_items.append(l_piece)
                }

                l_current = ""
            } else {
                l_current = (l_current + "\(l_ch)")
            }

        }

        if l_in_string {
            throw FaberRuntimeError.error("line \(p_line_no): unclosed string in array")
        }

        let l_tail: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(l_current)
        if (l_tail.unicodeScalars.count > 0) {
            l_items.append(l_tail)
        }

        return l_items
    }

    static func parse_number_val(_ p_raw: String, _ p_label: String, _ p_line_no: Int) throws -> Double {
        let l_cleaned: String = { (s: String, f: String, t: String) -> String in let hs = Array(s.unicodeScalars); let fs = Array(f.unicodeScalars); let ts = t.unicodeScalars; var v = String.UnicodeScalarView(); if fs.isEmpty { v.append(contentsOf: ts); for c in hs { v.append(c); v.append(contentsOf: ts) }; return String(v) }; var i = 0; while i < hs.count { if hs[i...].starts(with: fs) { v.append(contentsOf: ts); i += fs.count } else { v.append(hs[i]); i += 1 } }; return String(v) }({ (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(p_raw), "_", "")
        if (l_cleaned.unicodeScalars.count == 0) {
            throw FaberRuntimeError.error("line \(p_line_no): \(p_label) must be a number")
        }

        let l_parsed: Double = Double(String(describing: l_cleaned)) ?? -999999999.0
        if ((l_parsed == -999999999.0) && (l_cleaned != "-999999999.0")) {
            throw FaberRuntimeError.error("line \(p_line_no): \(p_label) must be a number (got \({ (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(p_raw)))")
        }

        if !(l_parsed).isFinite {
            throw FaberRuntimeError.error("line \(p_line_no): \(p_label) must be a finite number")
        }

        return l_parsed
    }

    static func parse_string_list(_ p_raw: String, _ p_line_no: Int) throws -> [String] {
        let l_elems: [String] = try split_array_elements(p_raw, p_line_no)
        var l_out: [String] = []
        for l_elem in l_elems {
            l_out.append(try unquote_string(l_elem, p_line_no))
        }

        return l_out
    }

    static func parse_number_list(_ p_raw: String, _ p_label: String, _ p_line_no: Int) throws -> FaberRef<[Double]> {
        let l_elems: [String] = try split_array_elements(p_raw, p_line_no)
        var _fabbox_l_out: FaberRef<[Double]> = FaberRef([])
        var l_out: [Double] { get { _fabbox_l_out.value } set { _fabbox_l_out.value = newValue } }
        for l_elem in l_elems {
            l_out.append(try parse_number_val(l_elem, p_label, p_line_no))
        }

        return _fabbox_l_out
    }

    static func validate(_ p_cfg: DiskwatchConfig) throws {
        if !p_cfg.volume.unicodeScalars.starts(with: "/".unicodeScalars) {
            throw FaberRuntimeError.error("disk.volume must be an absolute path")
        }

        if ((p_cfg.sample_interval < 5.0) || (p_cfg.sample_interval > 600.0)) {
            throw FaberRuntimeError.error("disk.sample_seconds must be between 5 and 600")
        }

        if ((p_cfg.critical_percent <= 0.0) || (p_cfg.critical_percent > 100.0)) {
            throw FaberRuntimeError.error("disk.critical_percent must be above 0 and at most 100")
        }

        var l_prev_warn: Double = Double(-1.0)
        for l_p in p_cfg.warn_percents {
            if ((l_p <= 0.0) || (l_p >= p_cfg.critical_percent)) {
                throw FaberRuntimeError.error("disk.warn_percents must each be above 0 and below disk.critical_percent")
            }

            if ((l_prev_warn >= 0.0) && (l_p <= l_prev_warn)) {
                throw FaberRuntimeError.error("disk.warn_percents must be in ascending order")
            }

            l_prev_warn = l_p
        }

        if ((p_cfg.rearm_margin < 0.0) || (p_cfg.rearm_margin >= 20.0)) {
            throw FaberRuntimeError.error("disk.rearm_margin must be at least 0 and below 20")
        }

        if ((p_cfg.full_critical <= 0.0) || (p_cfg.full_warn <= p_cfg.full_critical)) {
            throw FaberRuntimeError.error("disk.full_warn_minutes must be above disk.full_critical_minutes, which must be above 0")
        }

        if (p_cfg.roots.count == 0) {
            throw FaberRuntimeError.error("watch.roots must name at least one folder")
        }

        var l_seen_roots: [String: Bool] = [:]
        for l_root in p_cfg.roots {
            if (!l_root.unicodeScalars.starts(with: "/".unicodeScalars) || (l_root == "/")) {
                throw FaberRuntimeError.error("watch.roots entries must be absolute folders other than /: \(l_root)")
            }

            if (l_seen_roots[l_root] != nil) {
                throw FaberRuntimeError.error("watch.roots lists a folder twice")
            }

            l_seen_roots[l_root] = true
            for l_other in p_cfg.roots {
                if ((l_other != l_root) && path_contains(l_other, l_root)) {
                    throw FaberRuntimeError.error("watch.roots must not nest: \(l_root) is inside \(l_other)")
                }

            }

        }

        for l_w in p_cfg.whole {
            var l_inside: Bool = false
            for l_root in p_cfg.roots {
                if path_contains(l_root, l_w) {
                    l_inside = true
                }

            }

            if !l_inside {
                throw FaberRuntimeError.error("watch.whole entries must be inside a watch root: \(l_w)")
            }

        }

        for l_rule in p_cfg.growth_rules {
            if ((l_rule.window <= 0.0) || (l_rule.bytes <= 0)) {
                throw FaberRuntimeError.error("growth minutes and GB must be above 0")
            }

        }

        if (p_cfg.idle_age <= 0.0) {
            throw FaberRuntimeError.error("idle.days must be above 0")
        }

        if ((p_cfg.idle_count < 1) || (p_cfg.idle_count > 20)) {
            throw FaberRuntimeError.error("idle.count must be between 1 and 20")
        }

    }

    static func parse_config(_ p_text: String, _ p_home: String) throws -> DiskwatchConfig {
        var l_cfg: DiskwatchConfig = defaults(p_home)
        var l_current_table: String = ""
        var l_seen_tables: [String: Bool] = [:]
        var l_seen_keys: [String: Bool] = [:]
        var l_short_window: Double = Double(300.0)
        var l_short_bytes: Int = faberXMulIntStore(5, GIGABYTE, "declaration of `short_bytes`", "")
        var l_long_window: Double = Double(3600.0)
        var l_long_bytes: Int = faberXMulIntStore(20, GIGABYTE, "declaration of `long_bytes`", "")
        let l_lines: [String] = { (s: String, d: String) -> [String] in let hs = Array(s.unicodeScalars); let ds = Array(d.unicodeScalars); var out: [String] = []; if ds.isEmpty { out.append(""); for c in hs { out.append(String(c)) }; out.append(""); return out }; var cur = String.UnicodeScalarView(); var i = 0; while i < hs.count { if hs[i...].starts(with: ds) { out.append(String(cur)); cur = String.UnicodeScalarView(); i += ds.count } else { cur.append(hs[i]); i += 1 } }; out.append(String(cur)); return out }({ (s: String, f: String, t: String) -> String in let hs = Array(s.unicodeScalars); let fs = Array(f.unicodeScalars); let ts = t.unicodeScalars; var v = String.UnicodeScalarView(); if fs.isEmpty { v.append(contentsOf: ts); for c in hs { v.append(c); v.append(contentsOf: ts) }; return String(v) }; var i = 0; while i < hs.count { if hs[i...].starts(with: fs) { v.append(contentsOf: ts); i += fs.count } else { v.append(hs[i]); i += 1 } }; return String(v) }(p_text, "\r\n", "\n"), "\n")
        for (l_idx, l_raw) in l_lines.enumerated() {
            let l_line_no: Int = faberXAddIntStore(l_idx, 1, "declaration of `line_no`", "")
            let l_line: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(strip_comment(l_raw))
            if (l_line.unicodeScalars.count == 0) {
                continue
            }

            if l_line.unicodeScalars.starts(with: "[".unicodeScalars) {
                if !l_line.unicodeScalars.reversed().starts(with: "]".unicodeScalars.reversed()) {
                    throw FaberRuntimeError.error("line \(l_line_no): bad table header")
                }

                let l_tname: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(({ let _fabrecv = l_line; let _fablo = 1; let _fabend = faberXStore(faberXSubWide(Int128(l_line.unicodeScalars.count), 1), Int128.self, "i128", "expression result", ""); let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })())
                if !is_valid_ident(l_tname) {
                    throw FaberRuntimeError.error("line \(l_line_no): bad table name")
                }

                if ((((l_tname != "disk") && (l_tname != "watch")) && (l_tname != "growth")) && (l_tname != "idle")) {
                    throw FaberRuntimeError.error("unknown table [\(l_tname)]")
                }

                if (l_seen_tables[l_tname] != nil) {
                    throw FaberRuntimeError.error("line \(l_line_no): table [\(l_tname)] repeated")
                }

                l_seen_tables[l_tname] = true
                l_current_table = l_tname
                continue
            }

            if (l_current_table.unicodeScalars.count == 0) {
                throw FaberRuntimeError.error("line \(l_line_no): key outside a table")
            }

            var l_eq_pos: Int = -1
            var l_j: Int = 0
            for l_ch in (l_line).unicodeScalars {
                if (l_ch == Unicode.Scalar(UInt32(0x3d))!) {
                    l_eq_pos = l_j
                    break
                }

                l_j = faberXAddIntStore(l_j, 1, "assignment to `j`", "")
            }

            if (l_eq_pos < 0) {
                throw FaberRuntimeError.error("line \(l_line_no): expected key = value")
            }

            let l_key: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(({ let _fabrecv = l_line; let _fablo = 0; let _fabend = l_eq_pos; let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })())
            let l_val: String = { (s: String) -> String in let u = Array(s.unicodeScalars); var a = 0; var b = u.count; while a < b && u[a].properties.isWhitespace { a += 1 }; while b > a && u[b - 1].properties.isWhitespace { b -= 1 }; var v = String.UnicodeScalarView(); v.append(contentsOf: u[a..<b]); return String(v) }(({ let _fabrecv = l_line; let _fablo = faberXStore(faberXAddInt(l_eq_pos, 1), Int128.self, "i128", "expression result", ""); let _fabend = l_line.unicodeScalars.count; let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })())
            if !is_valid_ident(l_key) {
                throw FaberRuntimeError.error("line \(l_line_no): bad key")
            }

            let l_full_key: String = "\(l_current_table).\(l_key)"
            if (l_seen_keys[l_full_key] != nil) {
                throw FaberRuntimeError.error("line \(l_line_no): \(l_key) repeated")
            }

            l_seen_keys[l_full_key] = true
            if (l_current_table == "disk") {
                if (l_key == "volume") {
                    l_cfg.volume = expand_path(try unquote_string(l_val, l_line_no), p_home)
                } else if (l_key == "sample_seconds") {
                    l_cfg.sample_interval = try parse_number_val(l_val, l_full_key, l_line_no)
                } else if (l_key == "warn_percents") {
                    l_cfg._fabbox_warn_percents = try parse_number_list(l_val, l_full_key, l_line_no)
                } else if (l_key == "critical_percent") {
                    l_cfg.critical_percent = try parse_number_val(l_val, l_full_key, l_line_no)
                } else if (l_key == "rearm_margin") {
                    l_cfg.rearm_margin = try parse_number_val(l_val, l_full_key, l_line_no)
                } else if (l_key == "full_warn_minutes") {
                    l_cfg.full_warn = (try parse_number_val(l_val, l_full_key, l_line_no) * 60.0)
                } else if (l_key == "full_critical_minutes") {
                    l_cfg.full_critical = (try parse_number_val(l_val, l_full_key, l_line_no) * 60.0)
                } else {
                    throw FaberRuntimeError.error("unknown key \(l_full_key)")
                }

            } else if (l_current_table == "watch") {
                if (l_key == "roots") {
                    let l_raw_roots: [String] = try parse_string_list(l_val, l_line_no)
                    var _fabbox_l_expanded: FaberRef<[String]> = FaberRef([])
                    var l_expanded: [String] { get { _fabbox_l_expanded.value } set { _fabbox_l_expanded.value = newValue } }
                    for l_r in l_raw_roots {
                        l_expanded.append(expand_path(l_r, p_home))
                    }

                    l_cfg._fabbox_roots = _fabbox_l_expanded
                } else if (l_key == "whole") {
                    let l_raw_whole: [String] = try parse_string_list(l_val, l_line_no)
                    var _fabbox_l_expanded: FaberRef<[String]> = FaberRef([])
                    var l_expanded: [String] { get { _fabbox_l_expanded.value } set { _fabbox_l_expanded.value = newValue } }
                    for l_w in l_raw_whole {
                        l_expanded.append(expand_path(l_w, p_home))
                    }

                    l_cfg._fabbox_whole = _fabbox_l_expanded
                } else {
                    throw FaberRuntimeError.error("unknown key \(l_full_key)")
                }

            } else if (l_current_table == "growth") {
                if (l_key == "short_minutes") {
                    l_short_window = (try parse_number_val(l_val, l_full_key, l_line_no) * 60.0)
                } else if (l_key == "short_gb") {
                    let l_gb: Double = Double(try parse_number_val(l_val, l_full_key, l_line_no))
                    l_short_bytes = try ({ (v: Double) throws -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { throw FaberRuntimeError.error("float to integer conversion out of range") }; return Int(t) })((l_gb * 1000000000.0))
                } else if (l_key == "long_minutes") {
                    l_long_window = (try parse_number_val(l_val, l_full_key, l_line_no) * 60.0)
                } else if (l_key == "long_gb") {
                    let l_gb: Double = Double(try parse_number_val(l_val, l_full_key, l_line_no))
                    l_long_bytes = try ({ (v: Double) throws -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { throw FaberRuntimeError.error("float to integer conversion out of range") }; return Int(t) })((l_gb * 1000000000.0))
                } else {
                    throw FaberRuntimeError.error("unknown key \(l_full_key)")
                }

            } else if (l_current_table == "idle") {
                if (l_key == "days") {
                    l_cfg.idle_age = (try parse_number_val(l_val, l_full_key, l_line_no) * 86400.0)
                } else if (l_key == "count") {
                    let l_cnt: Double = Double(try parse_number_val(l_val, l_full_key, l_line_no))
                    l_cfg.idle_count = try ({ (v: Double) throws -> Int in let t = v.rounded(.towardZero); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { throw FaberRuntimeError.error("float to integer conversion out of range") }; return Int(t) })(l_cnt)
                } else {
                    throw FaberRuntimeError.error("unknown key \(l_full_key)")
                }

            }

        }

        l_cfg.growth_rules = [GrowthRule(window: l_short_window, bytes: l_short_bytes), GrowthRule(window: l_long_window, bytes: l_long_bytes)]
        try validate(l_cfg)
        return l_cfg
    }

    enum ConversioFault {
        case Failed(from: String, to: String)
        case OutOfRange(from: String, to: String)
    }

}

extension Config.ConversioFault: CustomStringConvertible {
    var description: String {
        switch self {
        case .Failed(let f0, let f1): return "ConversioFault.Failed { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        case .OutOfRange(let f0, let f1): return "ConversioFault.OutOfRange { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        }
    }
}

extension Config.ConversioFault: Hashable {}

enum Disk {

    static let SEVERITY_NORMAL: Int = 0

    static let SEVERITY_WARNING: Int = 1

    static let SEVERITY_CRITICAL: Int = 2

    class DiskSample: CustomStringConvertible, Equatable {
        var time: Double
        var total: Int
        var available: Int

        init(time p_time: Double, total p_total: Int, available p_available: Int) {
            self.time = p_time
            self.total = p_total
            self.available = p_available
        }

        var description: String { return "DiskSample { time = \(faberFractus64(self.time)), total = \(String(describing: self.total)), available = \(String(describing: self.available)) }" }
        static func == (lhs: DiskSample, rhs: DiskSample) -> Bool { return lhs.time == rhs.time && lhs.total == rhs.total && lhs.available == rhs.available }
    }

    static func sample_used(_ p_s: DiskSample) -> Int {
        return faberXStore(faberXSubWide(Int128(p_s.total), Int128(p_s.available)), Int.self, "i64", "return", "")
    }

    static func sample_percent_used(_ p_s: DiskSample) -> Double {
        if (p_s.total <= 0) {
            return 0.0
        }

        let l_used: Int = faberXStore(faberXSubWide(Int128(p_s.total), Int128(p_s.available)), Int.self, "i64", "declaration of `used`", "")
        return ((Double(l_used) / Double(p_s.total)) * 100.0)
    }

    class DiskTrend: CustomStringConvertible, Equatable {
        var short_window: Double
        var long_window: Double
        var minimum_span: Double
        var _fabbox_samples: FaberRef<[DiskSample]>
        var samples: [DiskSample] { get { _fabbox_samples.value } set { _fabbox_samples.value = newValue } }

        init(short_window p_short_window: Double, long_window p_long_window: Double, minimum_span p_minimum_span: Double, samples p_samples: FaberRef<[DiskSample]>) {
            self.short_window = p_short_window
            self.long_window = p_long_window
            self.minimum_span = p_minimum_span
            self._fabbox_samples = p_samples
        }

        convenience init(short_window p_short_window: Double, long_window p_long_window: Double, minimum_span p_minimum_span: Double, samples p_samples: [DiskSample]) {
            self.init(short_window: p_short_window, long_window: p_long_window, minimum_span: p_minimum_span, samples: FaberRef(p_samples))
        }

        var description: String { return "DiskTrend { short_window = \(faberFractus64(self.short_window)), long_window = \(faberFractus64(self.long_window)), minimum_span = \(faberFractus64(self.minimum_span)), samples = \(("[" + self.samples.map { String(describing: $0) }.joined(separator: ", ") + "]")) }" }
        static func == (lhs: DiskTrend, rhs: DiskTrend) -> Bool { return lhs.short_window == rhs.short_window && lhs.long_window == rhs.long_window && lhs.minimum_span == rhs.minimum_span && lhs.samples == rhs.samples }
    }

    static func new_disk_trend() -> DiskTrend {
        return DiskTrend(short_window: 300.0, long_window: 1800.0, minimum_span: 180.0, samples: FaberRef([]))
    }

    static func trend_add(_ p_trend: inout DiskTrend, _ p_sample: DiskSample) {
        let l_n: Int = p_trend.samples.count
        if (l_n > 0) {
            let l_last: DiskSample = p_trend.samples[faberChecked: Int(faberXSubWide(Int128(l_n), 1))]
            if (p_sample.time <= l_last.time) {
                return
            }

        }

        p_trend.samples.append(p_sample)
        let l_cutoff: Double = Double(((p_sample.time - p_trend.long_window) - 60.0))
        var _fabbox_l_kept: FaberRef<[DiskSample]> = FaberRef([])
        var l_kept: [DiskSample] { get { _fabbox_l_kept.value } set { _fabbox_l_kept.value = newValue } }
        for l_s in p_trend.samples {
            if (l_s.time >= l_cutoff) {
                l_kept.append(l_s)
            }

        }

        p_trend._fabbox_samples = _fabbox_l_kept
    }

    static func trend_fill_rate(_ p_trend: DiskTrend, _ p_window: Double) -> Double? {
        let l_n: Int = p_trend.samples.count
        if (l_n < 3) {
            return nil
        }

        let l_last: DiskSample = p_trend.samples[faberChecked: Int(faberXSubWide(Int128(l_n), 1))]
        let l_start: Double = Double((l_last.time - p_window))
        var l_points: [DiskSample] = []
        for l_s in p_trend.samples {
            if (l_s.time >= l_start) {
                l_points.append(l_s)
            }

        }

        let l_count: Int = l_points.count
        if (l_count < 3) {
            return nil
        }

        let l_first: DiskSample = l_points[faberChecked: 0]
        if ((l_last.time - l_first.time) < p_trend.minimum_span) {
            return nil
        }

        let l_count_f: Double = Double(l_count)
        var l_sum_time: Double = Double(0.0)
        var l_sum_free: Double = Double(0.0)
        for l_pt in l_points {
            l_sum_time = (l_sum_time + l_pt.time)
            l_sum_free = (l_sum_free + Double(l_pt.available))
        }

        let l_mean_time: Double = Double((l_sum_time / l_count_f))
        let l_mean_free: Double = Double((l_sum_free / l_count_f))
        var l_numerator: Double = Double(0.0)
        var l_denominator: Double = Double(0.0)
        for l_pt in l_points {
            let l_dt: Double = Double((l_pt.time - l_mean_time))
            l_numerator = (l_numerator + (l_dt * (Double(l_pt.available) - l_mean_free)))
            l_denominator = (l_denominator + (l_dt * l_dt))
        }

        if (l_denominator <= 0.0) {
            return nil
        }

        return (-l_numerator / l_denominator)
    }

    static func trend_time_to_full(_ p_trend: DiskTrend) -> Double? {
        let l_n: Int = p_trend.samples.count
        if (l_n == 0) {
            return nil
        }

        let l_last: DiskSample = p_trend.samples[faberChecked: Int(faberXSubWide(Int128(l_n), 1))]
        let l_short_opt: Double? = trend_fill_rate(p_trend, p_trend.short_window)
        if (l_short_opt == nil) {
            return nil
        }

        let l_short: Double = Double((l_short_opt ?? 0.0))
        if (l_short <= 0.0) {
            return nil
        }

        let l_long_opt: Double? = trend_fill_rate(p_trend, p_trend.long_window)
        let l_long: Double = Double((l_long_opt ?? l_short))
        let l_rate: Double = Double({ () -> Double in if (l_short < l_long) {
            return l_short
        } else {
            return l_long
        } }())
        if (l_rate <= 0.0) {
            return nil
        }

        return (Double(l_last.available) / l_rate)
    }

    class DiskEvents: CustomStringConvertible, Equatable {
        var warn_crossed: Double?
        var usage_critical: Bool
        var usage_critical_started: Bool
        var full_severity: Int
        var full_rose: Bool

        init(warn_crossed p_warn_crossed: Double?, usage_critical p_usage_critical: Bool, usage_critical_started p_usage_critical_started: Bool, full_severity p_full_severity: Int, full_rose p_full_rose: Bool) {
            self.warn_crossed = p_warn_crossed
            self.usage_critical = p_usage_critical
            self.usage_critical_started = p_usage_critical_started
            self.full_severity = p_full_severity
            self.full_rose = p_full_rose
        }

        var description: String { return "DiskEvents { warn_crossed = \((self.warn_crossed.map { faberFractus64($0) } ?? "none")), usage_critical = \((self.usage_critical ? "true" : "false")), usage_critical_started = \((self.usage_critical_started ? "true" : "false")), full_severity = \(String(describing: self.full_severity)), full_rose = \((self.full_rose ? "true" : "false")) }" }
        static func == (lhs: DiskEvents, rhs: DiskEvents) -> Bool { return lhs.warn_crossed == rhs.warn_crossed && lhs.usage_critical == rhs.usage_critical && lhs.usage_critical_started == rhs.usage_critical_started && lhs.full_severity == rhs.full_severity && lhs.full_rose == rhs.full_rose }
    }

    class DiskAlerts: CustomStringConvertible, Equatable {
        var _fabbox_levels: FaberRef<[Double]>
        var levels: [Double] { get { _fabbox_levels.value } set { _fabbox_levels.value = newValue } }
        var margin: Double
        var critical: Double
        var full_warn: Double
        var full_critical: Double
        var _fabbox_fired: FaberRef<[Bool]>
        var fired: [Bool] { get { _fabbox_fired.value } set { _fabbox_fired.value = newValue } }
        var full_severity: Int

        init(levels p_levels: FaberRef<[Double]>, margin p_margin: Double, critical p_critical: Double, full_warn p_full_warn: Double, full_critical p_full_critical: Double, fired p_fired: FaberRef<[Bool]>, full_severity p_full_severity: Int) {
            self._fabbox_levels = p_levels
            self.margin = p_margin
            self.critical = p_critical
            self.full_warn = p_full_warn
            self.full_critical = p_full_critical
            self._fabbox_fired = p_fired
            self.full_severity = p_full_severity
        }

        convenience init(levels p_levels: [Double], margin p_margin: Double, critical p_critical: Double, full_warn p_full_warn: Double, full_critical p_full_critical: Double, fired p_fired: [Bool], full_severity p_full_severity: Int) {
            self.init(levels: FaberRef(p_levels), margin: p_margin, critical: p_critical, full_warn: p_full_warn, full_critical: p_full_critical, fired: FaberRef(p_fired), full_severity: p_full_severity)
        }

        var description: String { return "DiskAlerts { levels = \(("[" + self.levels.map { faberFractus64($0) }.joined(separator: ", ") + "]")), margin = \(faberFractus64(self.margin)), critical = \(faberFractus64(self.critical)), full_warn = \(faberFractus64(self.full_warn)), full_critical = \(faberFractus64(self.full_critical)), fired = \(("[" + self.fired.map { ($0 ? "true" : "false") }.joined(separator: ", ") + "]")), full_severity = \(String(describing: self.full_severity)) }" }
        static func == (lhs: DiskAlerts, rhs: DiskAlerts) -> Bool { return lhs.levels == rhs.levels && lhs.margin == rhs.margin && lhs.critical == rhs.critical && lhs.full_warn == rhs.full_warn && lhs.full_critical == rhs.full_critical && lhs.fired == rhs.fired && lhs.full_severity == rhs.full_severity }
    }

    static func new_disk_alerts(_ p_c: Config.DiskwatchConfig) -> DiskAlerts {
        var _fabbox_l_levels: FaberRef<[Double]> = FaberRef([])
        var l_levels: [Double] { get { _fabbox_l_levels.value } set { _fabbox_l_levels.value = newValue } }
        for l_p in p_c.warn_percents {
            l_levels.append(l_p)
        }

        l_levels.append(p_c.critical_percent)
        var _fabbox_l_fired: FaberRef<[Bool]> = FaberRef([])
        var l_fired: [Bool] { get { _fabbox_l_fired.value } set { _fabbox_l_fired.value = newValue } }
        for l___itera_element_0 in l_levels {
            l_fired.append(false)
        }

        return DiskAlerts(levels: _fabbox_l_levels, margin: p_c.rearm_margin, critical: p_c.critical_percent, full_warn: p_c.full_warn, full_critical: p_c.full_critical, fired: _fabbox_l_fired, full_severity: SEVERITY_NORMAL)
    }

    static func holds_limit(_ p_time: Double, _ p_limit: Double, _ p_previous: Int, _ p_level: Int) -> Bool {
        return ((p_time < p_limit) || ((p_previous >= p_level) && (p_time < (p_limit * 1.5))))
    }

    static func compute_full_severity(_ p_time_opt: Double?, _ p_previous: Int, _ p_warn_limit: Double, _ p_critical: Double) -> Int {
        if (p_time_opt == nil) {
            return SEVERITY_NORMAL
        }

        let l_t: Double = Double((p_time_opt ?? 0.0))
        if holds_limit(l_t, p_critical, p_previous, SEVERITY_CRITICAL) {
            return SEVERITY_CRITICAL
        }

        if holds_limit(l_t, p_warn_limit, p_previous, SEVERITY_WARNING) {
            return SEVERITY_WARNING
        }

        return SEVERITY_NORMAL
    }

    static func alerts_update(_ p_alerts: inout DiskAlerts, _ p_percent: Double, _ p_time_to_full: Double?) -> DiskEvents {
        var l_warn_crossed: Double? = nil
        var l_critical_started: Bool = false
        var l_usage_critical: Bool = false
        for (l_i, l_level) in p_alerts.levels.enumerated() {
            let l_was_fired: Bool = p_alerts.fired[faberChecked: l_i]
            if (p_percent >= l_level) {
                if !l_was_fired {
                    p_alerts.fired[faberChecked: l_i] = true
                    if (l_level == p_alerts.critical) {
                        l_critical_started = true
                    } else {
                        l_warn_crossed = l_level
                    }

                }

            } else if (p_percent < (l_level - p_alerts.margin)) {
                p_alerts.fired[faberChecked: l_i] = false
            }

            if (l_level == p_alerts.critical) {
                l_usage_critical = p_alerts.fired[faberChecked: l_i]
            }

        }

        let l_previous: Int = p_alerts.full_severity
        let l_next_sev: Int = compute_full_severity(p_time_to_full, l_previous, p_alerts.full_warn, p_alerts.full_critical)
        p_alerts.full_severity = l_next_sev
        return DiskEvents(warn_crossed: l_warn_crossed, usage_critical: l_usage_critical, usage_critical_started: l_critical_started, full_severity: l_next_sev, full_rose: (l_next_sev > l_previous))
    }

    enum ConversioFault {
        case Failed(from: String, to: String)
        case OutOfRange(from: String, to: String)
    }

}

extension Disk.ConversioFault: CustomStringConvertible {
    var description: String {
        switch self {
        case .Failed(let f0, let f1): return "ConversioFault.Failed { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        case .OutOfRange(let f0, let f1): return "ConversioFault.OutOfRange { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        }
    }
}

extension Disk.ConversioFault: Hashable {}

enum Growth {


    class GrowthPoint: CustomStringConvertible, Equatable {
        var time: Double
        var bytes: Int

        init(time p_time: Double, bytes p_bytes: Int) {
            self.time = p_time
            self.bytes = p_bytes
        }

        var description: String { return "GrowthPoint { time = \(faberFractus64(self.time)), bytes = \(String(describing: self.bytes)) }" }
        static func == (lhs: GrowthPoint, rhs: GrowthPoint) -> Bool { return lhs.time == rhs.time && lhs.bytes == rhs.bytes }
    }

    class TopGrower: CustomStringConvertible, Equatable {
        var path: String
        var bytes: Int

        init(path p_path: String, bytes p_bytes: Int) {
            self.path = p_path
            self.bytes = p_bytes
        }

        var description: String { return "TopGrower { path = \(String(reflecting: self.path)), bytes = \(String(describing: self.bytes)) }" }
        static func == (lhs: TopGrower, rhs: TopGrower) -> Bool { return lhs.path == rhs.path && lhs.bytes == rhs.bytes }
    }

    class GrowthAlert: CustomStringConvertible {
        var path: String
        var rule: Config.GrowthRule
        var bytes: Int

        init(path p_path: String, rule p_rule: Config.GrowthRule, bytes p_bytes: Int) {
            self.path = p_path
            self.rule = p_rule
            self.bytes = p_bytes
        }

        var description: String { return "GrowthAlert { path = \(String(reflecting: self.path)), rule = \(String(describing: self.rule)), bytes = \(String(describing: self.bytes)) }" }
    }

    class GrowthHistory: CustomStringConvertible, Equatable {
        var keep: Double
        var _fabbox_series: FaberRef<[String: [GrowthPoint]]>
        var series: [String: [GrowthPoint]] { get { _fabbox_series.value } set { _fabbox_series.value = newValue } }
        var last_time: Double?

        init(keep p_keep: Double, series p_series: FaberRef<[String: [GrowthPoint]]>, last_time p_last_time: Double?) {
            self.keep = p_keep
            self._fabbox_series = p_series
            self.last_time = p_last_time
        }

        convenience init(keep p_keep: Double, series p_series: [String: [GrowthPoint]], last_time p_last_time: Double?) {
            self.init(keep: p_keep, series: FaberRef(p_series), last_time: p_last_time)
        }

        var description: String { return "GrowthHistory { keep = \(faberFractus64(self.keep)), series = \(("{" + self.series.map { String(reflecting: $0.key) + ": " + ("[" + $0.value.map { String(describing: $0) }.joined(separator: ", ") + "]") }.joined(separator: ", ") + "}")), last_time = \((self.last_time.map { faberFractus64($0) } ?? "none")) }" }
        static func == (lhs: GrowthHistory, rhs: GrowthHistory) -> Bool { return lhs.keep == rhs.keep && lhs.series == rhs.series && lhs.last_time == rhs.last_time }
    }

    static func new_growth_history(_ p_keep: Double) -> GrowthHistory {
        return GrowthHistory(keep: p_keep, series: FaberRef([:]), last_time: nil)
    }

    static func history_record(_ p_hist: inout GrowthHistory, _ p_time: Double, _ p_sizes: [String: Int]) {
        let l_prev_opt: Double? = p_hist.last_time
        if (l_prev_opt != nil) {
            if (p_time <= l_prev_opt!) {
                return
            }

        }

        let l_cutoff: Double = Double((p_time - p_hist.keep))
        var _fabbox_l_next_series: FaberRef<[String: [GrowthPoint]]> = FaberRef([:])
        var l_next_series: [String: [GrowthPoint]] { get { _fabbox_l_next_series.value } set { _fabbox_l_next_series.value = newValue } }
        for l_path in Array((p_sizes).keys) {
            let l_bytes: Int = (p_sizes[l_path] ?? 0)
            var _fabbox_l_pts: FaberRef<[GrowthPoint]> = FaberRef([])
            var l_pts: [GrowthPoint] { get { _fabbox_l_pts.value } set { _fabbox_l_pts.value = newValue } }
            let l_existing: [GrowthPoint]? = p_hist.series[l_path]
            if (l_existing != nil) {
                for l_p in l_existing! {
                    l_pts.append(l_p)
                }

            } else if (l_prev_opt != nil) {
                l_pts.append(GrowthPoint(time: (l_prev_opt ?? 0.0), bytes: 0))
            }

            l_pts.append(GrowthPoint(time: p_time, bytes: l_bytes))
            var l_first_inside: Int = -1
            for (l_i, l_p) in l_pts.enumerated() {
                if (l_p.time > l_cutoff) {
                    l_first_inside = l_i
                    break
                }

            }

            if (l_first_inside > 1) {
                var _fabbox_l_trimmed: FaberRef<[GrowthPoint]> = FaberRef([])
                var l_trimmed: [GrowthPoint] { get { _fabbox_l_trimmed.value } set { _fabbox_l_trimmed.value = newValue } }
                for l_i in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int128? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int128(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(faberXSubWide(Int128(l_first_inside), 1), Int128(l_pts.count), Int128(1))) {
                    l_trimmed.append(l_pts[faberChecked: l_i])
                }

                _fabbox_l_pts = _fabbox_l_trimmed
            }

            l_next_series[l_path] = l_pts
        }

        p_hist.last_time = p_time
        p_hist._fabbox_series = _fabbox_l_next_series
    }

    static func history_growth(_ p_hist: GrowthHistory, _ p_path: String, _ p_window: Double) -> Int? {
        let l_pts_opt: [GrowthPoint]? = p_hist.series[p_path]
        if (l_pts_opt == nil) {
            return nil
        }

        let l_pts: [GrowthPoint] = l_pts_opt!
        let l_n: Int = l_pts.count
        if (l_n == 0) {
            return nil
        }

        let l_last: GrowthPoint = l_pts[faberChecked: Int(faberXSubWide(Int128(l_n), 1))]
        let l_start: Double = Double((l_last.time - p_window))
        var l_base_bytes: Int = l_pts[faberChecked: 0].bytes
        for l_p in l_pts {
            if (l_p.time <= l_start) {
                l_base_bytes = l_p.bytes
            }

        }

        return faberXStore(faberXSubWide(Int128(l_last.bytes), Int128(l_base_bytes)), Int.self, "i64", "return", "")
    }

    static func history_top(_ p_hist: GrowthHistory, _ p_window: Double, _ p_count: Int) -> [TopGrower] {
        var l_grown: [TopGrower] = []
        for l_path in Array((p_hist.series).keys) {
            let l_delta_opt: Int? = history_growth(p_hist, l_path, p_window)
            if (l_delta_opt != nil) {
                let l_delta: Int = (l_delta_opt ?? 0)
                if (l_delta > 0) {
                    l_grown.append(TopGrower(path: l_path, bytes: l_delta))
                }

            }

        }

        let l_n: Int = l_grown.count
        for l_i in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(0, l_n, Int128(1))) {
            var l_best: Int = l_i
            for l_j in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int128? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int128(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(faberXAddInt(l_i, 1), Int128(l_n), Int128(1))) {
                let l_a: TopGrower = l_grown[faberChecked: l_j]
                let l_b: TopGrower = l_grown[faberChecked: l_best]
                if ((l_a.bytes > l_b.bytes) || ((l_a.bytes == l_b.bytes) && ((l_a.path).unicodeScalars.lexicographicallyPrecedes((l_b.path).unicodeScalars)))) {
                    l_best = faberXStore(Int128(l_j), Int.self, "i64", "assignment to `best`", "")
                }

            }

            if (l_best != l_i) {
                let l_tmp: TopGrower = l_grown[faberChecked: l_i]
                l_grown[faberChecked: l_i] = l_grown[faberChecked: l_best]
                l_grown[faberChecked: l_best] = l_tmp
            }

        }

        var l_out: [TopGrower] = []
        let l_take_n: Int = if (p_count < l_n) {
            p_count
        } else {
            l_n
        }

        for l_i in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(0, l_take_n, Int128(1))) {
            l_out.append(l_grown[faberChecked: l_i])
        }

        return l_out
    }

    class GrowthAlerter: CustomStringConvertible {
        var rules: [Config.GrowthRule]
        var last_fired: [String: Double]

        init(rules p_rules: [Config.GrowthRule], last_fired p_last_fired: [String: Double]) {
            self.rules = p_rules
            self.last_fired = p_last_fired
        }

        var description: String { return "GrowthAlerter { rules = \(("[" + self.rules.map { String(describing: $0) }.joined(separator: ", ") + "]")), last_fired = \(("{" + self.last_fired.map { String(reflecting: $0.key) + ": " + faberFractus64($0.value) }.joined(separator: ", ") + "}")) }" }
    }

    static func new_growth_alerter(_ p_rules: [Config.GrowthRule]) -> GrowthAlerter {
        return GrowthAlerter(rules: p_rules, last_fired: [:])
    }

    class GrowthCandidate: CustomStringConvertible {
        var path: String
        var rule_idx: Int
        var rule: Config.GrowthRule
        var bytes: Int

        init(path p_path: String, rule_idx p_rule_idx: Int, rule p_rule: Config.GrowthRule, bytes p_bytes: Int) {
            self.path = p_path
            self.rule_idx = p_rule_idx
            self.rule = p_rule
            self.bytes = p_bytes
        }

        var description: String { return "GrowthCandidate { path = \(String(reflecting: self.path)), rule_idx = \(String(describing: self.rule_idx)), rule = \(String(describing: self.rule)), bytes = \(String(describing: self.bytes)) }" }
    }

    static func history_candidates(_ p_hist: GrowthHistory, _ p_rules: [Config.GrowthRule], _ p_unit_paths: [String]) -> [GrowthCandidate] {
        let l_sorted_paths: [String] = p_unit_paths.sorted(by: { $0.unicodeScalars.lexicographicallyPrecedes($1.unicodeScalars) })
        var l_out: [GrowthCandidate] = []
        for l_path in l_sorted_paths {
            for (l_idx, l_rule) in p_rules.enumerated() {
                let l_grown_opt: Int? = history_growth(p_hist, l_path, l_rule.window)
                if (l_grown_opt == nil) {
                    continue
                }

                let l_grown: Int = (l_grown_opt ?? 0)
                if (l_grown < l_rule.bytes) {
                    continue
                }

                l_out.append(GrowthCandidate(path: l_path, rule_idx: l_idx, rule: l_rule, bytes: l_grown))
            }

        }

        return l_out
    }

    static func alerter_fire(_ p_alerter: inout GrowthAlerter, _ p_candidates: [GrowthCandidate], _ p_now: Double) -> [GrowthAlert] {
        var l_alerts: [GrowthAlert] = []
        var l_picked: [String: Bool] = [:]
        for l_c in p_candidates {
            let l_key: String = "\(l_c.path)::\(l_c.rule_idx)"
            let l_last_opt: Double? = p_alerter.last_fired[l_key]
            if (l_last_opt != nil) {
                let l_last: Double = Double((l_last_opt ?? 0.0))
                if ((p_now - l_last) < l_c.rule.window) {
                    continue
                }

            }

            p_alerter.last_fired[l_key] = p_now
            if (l_picked[l_c.path] == nil) {
                l_picked[l_c.path] = true
                l_alerts.append(GrowthAlert(path: l_c.path, rule: l_c.rule, bytes: l_c.bytes))
            }

        }

        return l_alerts
    }

    static func pick_idle_builds(_ p_units: [Apple.UnitRow], _ p_now: Double, _ p_age: Double, _ p_count: Int) -> [Apple.UnitRow] {
        var l_idle: [Apple.UnitRow] = []
        for l_u in p_units {
            if (((l_u.kind == "build") && ((p_now - l_u.newest) >= p_age)) && (l_u.bytes > 0)) {
                l_idle.append(l_u)
            }

        }

        let l_n: Int = l_idle.count
        for l_i in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(0, l_n, Int128(1))) {
            var l_best: Int = l_i
            for l_j in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int128? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int128(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(faberXAddInt(l_i, 1), Int128(l_n), Int128(1))) {
                let l_a: Apple.UnitRow = l_idle[faberChecked: l_j]
                let l_b: Apple.UnitRow = l_idle[faberChecked: l_best]
                if ((l_a.bytes > l_b.bytes) || ((l_a.bytes == l_b.bytes) && ((l_a.path).unicodeScalars.lexicographicallyPrecedes((l_b.path).unicodeScalars)))) {
                    l_best = faberXStore(Int128(l_j), Int.self, "i64", "assignment to `best`", "")
                }

            }

            if (l_best != l_i) {
                let l_tmp: Apple.UnitRow = l_idle[faberChecked: l_i]
                l_idle[faberChecked: l_i] = l_idle[faberChecked: l_best]
                l_idle[faberChecked: l_best] = l_tmp
            }

        }

        var l_out: [Apple.UnitRow] = []
        let l_take_n: Int = if (p_count < l_n) {
            p_count
        } else {
            l_n
        }

        for l_i in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(0, l_take_n, Int128(1))) {
            l_out.append(l_idle[faberChecked: l_i])
        }

        return l_out
    }

    static func format_scaled(_ p_sign: String, _ p_scaled: Double, _ p_unit: String) -> String {
        if (p_scaled >= 100.0) {
            let l_whole: Int = ({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })(p_scaled)
            return "\(p_sign)\(l_whole) \(p_unit)"
        }

        let l_tenths: Int = ({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })((p_scaled * 10.0))
        let l_whole: Int = faberXStore(faberXDiv(Int128(l_tenths), 10), Int.self, "i64", "expression result", "")
        let l_frac: Int = faberXStore(faberXMod(Int128(l_tenths), 10), Int.self, "i64", "expression result", "")
        return "\(p_sign)\(l_whole).\(l_frac) \(p_unit)"
    }

    static func format_bytes(_ p_value: Int) -> String {
        let l_sign: String = if (p_value < 0) {
            "-"
        } else {
            ""
        }

        let l_mag_i: Int = faberXStore({ () -> Int128 in if (p_value < 0) { return faberXNeg(Int128(p_value)) } else { return Int128(p_value) } }(), Int.self, "i64", "declaration of `mag_i`", "")
        let l_mag: Double = Double(l_mag_i)
        if (l_mag >= 1000000000000.0) {
            return format_scaled(l_sign, (l_mag / 1000000000000.0), "TB")
        }

        if (l_mag >= 1000000000.0) {
            return format_scaled(l_sign, (l_mag / 1000000000.0), "GB")
        }

        if (l_mag >= 1000000.0) {
            return format_scaled(l_sign, (l_mag / 1000000.0), "MB")
        }

        if (l_mag >= 1000.0) {
            return format_scaled(l_sign, (l_mag / 1000.0), "KB")
        }

        return "\(l_sign)\(l_mag_i) B"
    }

    static func format_duration(_ p_seconds: Double) -> String {
        if (p_seconds < 60.0) {
            return "under a minute"
        }

        let l_minutes: Int = ({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })((p_seconds / 60.0))
        if (l_minutes < 60) {
            return "\(l_minutes) min"
        }

        let l_hours: Int = faberXStore(faberXDiv(Int128(l_minutes), 60), Int.self, "i64", "expression result", "")
        if (l_hours < 48) {
            let l_rest: Int = faberXStore(faberXMod(Int128(l_minutes), 60), Int.self, "i64", "expression result", "")
            if ((l_rest == 0) || (l_hours >= 10)) {
                return "\(l_hours) h"
            }

            return "\(l_hours) h \(l_rest) min"
        }

        return "\(faberXDiv(Int128(l_hours), 24)) d"
    }

    static func format_path(_ p_path: String, _ p_home: String) -> String {
        if Config.path_contains(p_home, p_path) {
            return ("~" + ({ let _fabrecv = p_path; let _fablo = p_home.unicodeScalars.count; let _fabend = p_path.unicodeScalars.count; let _fabchars = Array(_fabrecv.unicodeScalars); let _fabrange = faberWindowBounds(_fablo, _fabend, inclusive: false, _fabchars.count, "text"); var _fabview = String.UnicodeScalarView(); _fabview.append(contentsOf: _fabchars[_fabrange]); return String(_fabview) })())
        }

        return p_path
    }

    static func short_label(_ p_path: String, _ p_home: String) -> String {
        let l_short: String = format_path(p_path, p_home)
        if (l_short.unicodeScalars.count <= 56) {
            return l_short
        }

        let l_parts: [String] = { (s: String, d: String) -> [String] in let hs = Array(s.unicodeScalars); let ds = Array(d.unicodeScalars); var out: [String] = []; if ds.isEmpty { out.append(""); for c in hs { out.append(String(c)) }; out.append(""); return out }; var cur = String.UnicodeScalarView(); var i = 0; while i < hs.count { if hs[i...].starts(with: ds) { out.append(String(cur)); cur = String.UnicodeScalarView(); i += ds.count } else { cur.append(hs[i]); i += 1 } }; out.append(String(cur)); return out }(l_short, "/")
        let l_n: Int = l_parts.count
        if (l_n <= 5) {
            return l_short
        }

        return "\(l_parts[faberChecked: 0])/\(l_parts[faberChecked: 1])/…/\(l_parts[faberChecked: Int(faberXSubWide(Int128(l_n), 3))])/\(l_parts[faberChecked: Int(faberXSubWide(Int128(l_n), 2))])/\(l_parts[faberChecked: Int(faberXSubWide(Int128(l_n), 1))])"
    }

    enum ConversioFault {
        case Failed(from: String, to: String)
        case OutOfRange(from: String, to: String)
    }

}

extension Growth.ConversioFault: CustomStringConvertible {
    var description: String {
        switch self {
        case .Failed(let f0, let f1): return "ConversioFault.Failed { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        case .OutOfRange(let f0, let f1): return "ConversioFault.OutOfRange { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        }
    }
}

extension Growth.ConversioFault: Hashable {}

// Generated by radix - do not edit

import Foundation

import Dispatch

private final class FaberSyncGeneratorState<Element> {
    let ready = DispatchSemaphore(value: 0)
    let demand = DispatchSemaphore(value: 0)
    let lock = NSLock()
    var value: Element?
    var finished = false
    var cancelled = false

    func send(_ value: Element) -> Bool {
        lock.lock()
        if cancelled {
            lock.unlock()
            return false
        }
        self.value = value
        lock.unlock()
        ready.signal()
        demand.wait()
        lock.lock()
        let active = !cancelled
        lock.unlock()
        return active
    }

    func finish() {
        lock.lock()
        finished = true
        lock.unlock()
        ready.signal()
    }
}

public final class FaberSyncGenerator<Element>: IteratorProtocol, Sequence {
    public typealias Iterator = FaberSyncGenerator<Element>
    private let state: FaberSyncGeneratorState<Element>

    public init(_ produce: @escaping (@escaping (Element) -> Bool) -> Void) {
        let state = FaberSyncGeneratorState<Element>()
        self.state = state
        Thread {
            state.demand.wait()
            state.lock.lock()
            let cancelled = state.cancelled
            state.lock.unlock()
            guard !cancelled else { return }
            produce { state.send($0) }
            state.finish()
        }.start()
    }

    public func next() -> Element? {
        state.lock.lock()
        if state.finished || state.cancelled {
            state.lock.unlock()
            return nil
        }
        state.lock.unlock()
        state.demand.signal()
        state.ready.wait()
        state.lock.lock()
        defer { state.lock.unlock() }
        return state.finished ? nil : state.value
    }

    public func makeIterator() -> Self { self }

    deinit {
        state.lock.lock()
        state.cancelled = true
        state.lock.unlock()
        state.demand.signal()
    }
}

func faberXChk(_ v: Int128) -> Int128 {
    if v < -9223372036854775808 || v > 18446744073709551615 { faberFail("integer overflow", 70) }
    return v
}

func faberXAdd(_ a: Int128, _ b: Int128) -> Int128 { return faberXChk(a + b) }

func faberXAddInt(_ a: Int, _ b: Int) -> Int128 {
    let (v, overflow) = a.addingReportingOverflow(b)
    if !overflow { return Int128(v) }
    return faberXChk(Int128(a) + Int128(b))
}

func faberXAddIntStore(_ a: Int, _ b: Int, _ pos: String, _ extra: String) -> Int {
    let (v, overflow) = a.addingReportingOverflow(b)
    if !overflow { return v }
    return faberXStore(faberXAddInt(a, b), Int.self, "i64", pos, extra)
}

func faberXSub(_ a: Int128, _ b: Int128) -> Int128 { return faberXChk(a - b) }

func faberXMul(_ a: Int128, _ b: Int128) -> Int128 {
    let (v, o) = a.multipliedReportingOverflow(by: b)
    if o { faberFail("integer overflow", 70) }
    return faberXChk(v)
}

func faberXMulInt(_ a: Int, _ b: Int) -> Int128 {
    let (v, overflow) = a.multipliedReportingOverflow(by: b)
    if !overflow { return Int128(v) }
    let (wide, wideOverflow) = Int128(a).multipliedReportingOverflow(by: Int128(b))
    if wideOverflow { faberFail("integer overflow", 70) }
    return faberXChk(wide)
}

func faberXMulIntStore(_ a: Int, _ b: Int, _ pos: String, _ extra: String) -> Int {
    let (v, overflow) = a.multipliedReportingOverflow(by: b)
    if !overflow { return v }
    return faberXStore(faberXMulInt(a, b), Int.self, "i64", pos, extra)
}

func faberXSum<T: BinaryInteger>(_ values: [T]) -> Int128 {
    var total: Int128 = 0
    for value in values { total = faberXAdd(total, Int128(value)) }
    return total
}

func faberXAbs(_ a: Int128) -> Int128 { return faberXChk(a < 0 ? -a : a) }

func faberXPow(_ base: Int128, _ exponent: Int128) -> Int128 {
    if exponent < 0 { faberFail("integer power failed: negative exponent", 70) }
    var accumulator: Int128 = 1
    var b = base
    var e = exponent
    while e > 0 {
        if e % 2 != 0 { accumulator = faberXMul(accumulator, b) }
        e /= 2
        if e > 0 { b = faberXMul(b, b) }
    }
    return accumulator
}

func faberXDiv(_ a: Int128, _ b: Int128) -> Int128 {
    if b == 0 { faberFail("integer division failed", 70) }
    var q = a / b
    if a % b != 0 && ((a < 0) != (b < 0)) { q -= 1 }
    return faberXChk(q)
}

func faberXMod(_ a: Int128, _ b: Int128) -> Int128 {
    if b == 0 { faberFail("integer division failed", 70) }
    var r = a % b
    if r != 0 && ((r < 0) != (b < 0)) { r += b }
    return faberXChk(r)
}

func faberXShl(_ a: Int128, _ n: Int128) -> Int128 {
    if n < 0 { faberFail("negative shift count", 70) }
    if a == 0 { return 0 }
    if n > 64 { faberFail("integer overflow", 70) }
    let (v, o) = a.multipliedReportingOverflow(by: Int128(1) << n)
    if o { faberFail("integer overflow", 70) }
    return faberXChk(v)
}

func faberXShr(_ a: Int128, _ n: Int128) -> Int128 {
    if n < 0 { faberFail("negative shift count", 70) }
    if n >= 127 { return a < 0 ? -1 : 0 }
    return a >> n
}

func faberXAnd(_ a: Int128, _ b: Int128) -> Int128 { return faberXChk(a & b) }

func faberXOr(_ a: Int128, _ b: Int128) -> Int128 { return faberXChk(a | b) }

func faberXXor(_ a: Int128, _ b: Int128) -> Int128 { return faberXChk(a ^ b) }

func faberXNeg(_ a: Int128) -> Int128 { return faberXChk(-a) }

func faberXNot(_ a: Int128) -> Int128 { return faberXChk(-a - 1) }

func faberXAddWide(_ a: Int128, _ b: Int128) -> Int128 {
    let (v, o) = a.addingReportingOverflow(b)
    if o { faberFail("integer overflow", 70) }
    return v
}

func faberXSubWide(_ a: Int128, _ b: Int128) -> Int128 {
    let (v, o) = a.subtractingReportingOverflow(b)
    if o { faberFail("integer overflow", 70) }
    return v
}

func faberXMulWide(_ a: Int128, _ b: Int128) -> Int128 {
    let (v, o) = a.multipliedReportingOverflow(by: b)
    if o { faberFail("integer overflow", 70) }
    return v
}

func faberXDivWide(_ a: Int128, _ b: Int128) -> Int128 {
    if b == 0 { faberFail("integer division failed", 70) }
    if a == Int128.min && b == -1 { faberFail("integer overflow", 70) }
    var q = a / b
    if a % b != 0 && ((a < 0) != (b < 0)) { q -= 1 }
    return q
}

func faberXModWide(_ a: Int128, _ b: Int128) -> Int128 {
    if b == 0 { faberFail("integer division failed", 70) }
    if a == Int128.min && b == -1 { return 0 }
    var r = a % b
    if r != 0 && ((r < 0) != (b < 0)) { r += b }
    return r
}

func faberXShlWide(_ a: Int128, _ n: Int128) -> Int128 {
    if n < 0 { faberFail("negative shift count", 70) }
    if a == 0 { return 0 }
    if n > 126 { faberFail("integer overflow", 70) }
    let (v, o) = a.multipliedReportingOverflow(by: Int128(1) << n)
    if o { faberFail("integer overflow", 70) }
    return v
}

func faberXAndWide(_ a: Int128, _ b: Int128) -> Int128 { return a & b }

func faberXOrWide(_ a: Int128, _ b: Int128) -> Int128 { return a | b }

func faberXXorWide(_ a: Int128, _ b: Int128) -> Int128 { return a ^ b }

func faberXNegWide(_ a: Int128) -> Int128 {
    if a == Int128.min { faberFail("integer overflow", 70) }
    return -a
}

func faberXNotWide(_ a: Int128) -> Int128 { return ~a }

func faberXAbsWide(_ a: Int128) -> Int128 {
    if a == Int128.min { faberFail("integer overflow", 70) }
    return a < 0 ? -a : a
}

func faberXDivF<F: BinaryFloatingPoint>(_ a: Int128, _ b: Int128, _ ty: F.Type) -> F {
    if b == 0 { faberFail("integer division failed", 70) }
    return F(a) / F(b)
}

func faberXCmpF(_ a: Int128, _ f: Double) -> Int? {
    if f.isNaN { return nil }
    if f >= 170141183460469231731687303715884105728.0 { return -1 }
    if f < -170141183460469231731687303715884105728.0 { return 1 }
    let w = f.rounded(.towardZero)
    let wx = Int128(w)
    if a < wx { return -1 }
    if a > wx { return 1 }
    let fr = f - w
    if fr > 0 { return -1 }
    if fr < 0 { return 1 }
    return 0
}

func faberXLtF(_ a: Int128, _ f: Double) -> Bool { if let c = faberXCmpF(a, f) { return c < 0 }; return false }

func faberXLeF(_ a: Int128, _ f: Double) -> Bool { if let c = faberXCmpF(a, f) { return c <= 0 }; return false }

func faberXGtF(_ a: Int128, _ f: Double) -> Bool { if let c = faberXCmpF(a, f) { return c > 0 }; return false }

func faberXGeF(_ a: Int128, _ f: Double) -> Bool { if let c = faberXCmpF(a, f) { return c >= 0 }; return false }

func faberXEqF(_ a: Int128, _ f: Double) -> Bool { if let c = faberXCmpF(a, f) { return c == 0 }; return false }

// `≈` on integers: 10^9 * |a - b| <= max(|a|, |b|), exactly.
func faberXApprox(_ a: Int128, _ b: Int128) -> Bool {
    let distance = a > b ? UInt128(bitPattern: a &- b) : UInt128(bitPattern: b &- a)
    let am = a < 0 ? UInt128(bitPattern: 0 &- a) : UInt128(bitPattern: a)
    let bm = b < 0 ? UInt128(bitPattern: 0 &- b) : UInt128(bitPattern: b)
    let (scaled, overflow) = distance.multipliedReportingOverflow(by: 1000000000)
    if overflow { return false }
    return scaled <= (am > bm ? am : bm)
}

func faberXStore<T: FixedWidthInteger>(_ a: Int128, _ ty: T.Type, _ name: String, _ pos: String, _ extra: String) -> T {
    if let v = T(exactly: a) { return v }
    var msg = "\(a) does not fit in `\(name)` (\(pos))\(extra)"
    if a < 0 && !T.isSigned { msg += " (a negative value cannot be stored in an unsigned slot)" }
    msg += " (integer overflow)"
    faberFail(msg, 70)
}

func faberInfNarrowed<T: FixedWidthInteger>(_ value: Magnus, _ ty: T.Type) -> T? {
    if T.isSigned { return value.toInt64().flatMap { T(exactly: $0) } }
    return value.toUInt64().flatMap { T(exactly: $0) }
}

func faberInfNarrow<T: FixedWidthInteger>(_ value: Magnus, _ ty: T.Type, _ name: String) -> T {
    if let narrowed = faberInfNarrowed(value, ty) { return narrowed }
    faberFail("integer conversion out of range", 65)
}

func faberInfStore<T: FixedWidthInteger>(_ value: Magnus, _ ty: T.Type, _ name: String, _ pos: String, _ extra: String) -> T {
    if let narrowed = faberInfNarrowed(value, ty) { return narrowed }
    var msg = "\(value) does not fit in `\(name)` (\(pos))\(extra)"
    if value.isNegative && !T.isSigned { msg += " (a negative value cannot be stored in an unsigned slot)" }
    faberFail(msg, 70)
}

func faberFractusPlain(_ description: String) -> String {
    var text = Substring(description)
    var sign = ""
    if text.hasPrefix("-") {
        sign = "-"
        text = text.dropFirst()
    }
    var exponent = 0
    if let marker = text.firstIndex(where: { $0 == "e" || $0 == "E" }) {
        exponent = Int(text[text.index(after: marker)...]) ?? 0
        text = text[..<marker]
    }
    var whole = Substring(text)
    var fraction = Substring("")
    if let dot = text.firstIndex(of: ".") {
        whole = text[..<dot]
        fraction = text[text.index(after: dot)...]
    }
    let digits = Array(String(whole) + String(fraction))
    let point = whole.count + exponent
    var shown: String
    if point <= 0 {
        shown = "0." + String(repeating: "0", count: -point) + String(digits)
    } else if point >= digits.count {
        shown = String(digits) + String(repeating: "0", count: point - digits.count) + ".0"
    } else {
        shown = String(digits[..<point]) + "." + String(digits[point...])
    }
    return sign + shown
}

func faberFractus64(_ value: Double) -> String {
    if value.isNaN { return "NaN" }
    if value.isInfinite { return value < 0 ? "-inf" : "inf" }
    if value.rounded(.towardZero) == value {
        let sign = value.sign == .minus ? "-" : ""
        let magnitude = value.magnitude
        if magnitude < 9.0e18 { return sign + String(UInt64(magnitude)) + ".0" }
        var digits = Array(String(magnitude.significandBitPattern | (UInt64(1) << 52)).utf8.reversed().map { $0 - 48 })
        for _ in 0..<(Int(magnitude.exponent) - 52) {
            var carry: UInt8 = 0
            for index in 0..<digits.count {
                let doubled = digits[index] * 2 + carry
                digits[index] = doubled % 10
                carry = doubled / 10
            }
            if carry > 0 { digits.append(carry) }
        }
        return sign + String(decoding: digits.reversed().map { $0 + 48 }, as: UTF8.self) + ".0"
    }
    return faberFractusPlain(value.description)
}

func faberFractus32(_ value: Float) -> String {
    if value.isNaN { return "NaN" }
    if value.isInfinite { return value < 0 ? "-inf" : "inf" }
    return faberFractusPlain(value.description)
}

enum FaberValor: Equatable {
    case nihil
    case numerus(Int128)
    case magnus(Magnus)
    case fractus(Double)
    case textus(String)
    case bivalens(Bool)
    case lista([FaberValor])
    case tabula([String: FaberValor])
    case instans(FaberSizedInstans)

    static func == (lhs: FaberValor, rhs: FaberValor) -> Bool {
        switch (lhs, rhs) {
        case (.nihil, .nihil): return true
        case let (.numerus(a), .numerus(b)): return a == b
        case let (.magnus(a), .magnus(b)): return a == b
        case let (.magnus(a), .numerus(b)), let (.numerus(b), .magnus(a)):
            return a == Magnus(signedHigh: Int64(truncatingIfNeeded: b >> 64), low: UInt64(truncatingIfNeeded: b))
        case let (.fractus(a), .fractus(b)): return a == b
        case let (.textus(a), .textus(b)): return a == b
        case let (.bivalens(a), .bivalens(b)): return a == b
        case let (.lista(a), .lista(b)): return a == b
        case let (.tabula(a), .tabula(b)): return a == b
        case let (.instans(a), .instans(b)): return a == b
        default: return false
        }
    }
}
func faberValorBox(_ v: Any) -> FaberValor {
    switch v {
    case let b as Bool: return .bivalens(b)
    case let m as Magnus: return .magnus(m)
    case let n as Int128: return .numerus(n)
    case let i as Int: return .numerus(Int128(i))
    case let u as UInt8: return .numerus(Int128(u))
    case let u as UInt32: return .numerus(Int128(u))
    case let u as UInt64: return .numerus(Int128(u))
    case let i as Int64: return .numerus(Int128(i))
    case let i as Int32: return .numerus(Int128(i))
    case let i as Int16: return .numerus(Int128(i))
    case let f as Double: return .fractus(f)
    case let f as Float: return .fractus(Double(f))
    case let s as String: return .textus(s)
    case let d as Date: return .instans(FaberSizedInstans(sec: Int64(floor(d.timeIntervalSince1970)), nsec: 0, digits: 0))
    case let si as FaberSizedInstans: return .instans(si)
    case let bytes as [UInt8]: return .lista(bytes.map { .numerus(Int128($0)) })
    case let l as [FaberValor]: return .lista(l)
    case let l as [Any]: return .lista(l.map { faberValorBox($0) })
    case let m as [String: FaberValor]: return .tabula(m)
    case let m as [String: Any]: return .tabula(m.mapValues { faberValorBox($0) })
    default: return .textus(String(describing: v))
    }
}
func faberValorShow(_ v: FaberValor) -> String {
    switch v {
    case .nihil: return "none"
    case .numerus(let n): return String(n)
    case .magnus(let m): return m.description
    case .fractus(let f): return faberFractus64(f)
    case .textus(let s): return s
    case .bivalens(let b): return b ? "true" : "false"
    case .lista(let l): return "[" + l.map { faberValorShow($0) }.joined(separator: ", ") + "]"
    case .tabula(let m): return "{" + m.map { "\($0): \(faberValorShow($1))" }.sorted { $0 < $1 }.joined(separator: ", ") + "}"
    case .instans(let i): return i.description
    }
}
extension FaberValor: CustomStringConvertible {
    var description: String { faberValorShow(self) }
}
func faberValorN(_ v: FaberValor) -> Int128? {
    if case .numerus(let n) = v { return n }
    if case .magnus(let m) = v, let n = m.toInt64() { return Int128(n) }
    return nil
}
func faberValorF(_ v: FaberValor) -> Double? {
    switch v {
    case .fractus(let f): return f
    case .numerus(let n): return Double(n)
    case .magnus(let m): return m.toDouble()
    default: return nil
    }
}
func faberValorS(_ v: FaberValor) -> String? {
    if case .textus(let s) = v { return s }
    return nil
}
func faberValorB(_ v: FaberValor) -> Bool? {
    if case .bivalens(let b) = v { return b }
    return nil
}
func faberValorL(_ v: FaberValor) -> [FaberValor]? {
    if case .lista(let l) = v { return l }
    return nil
}
func faberValorM(_ v: FaberValor) -> [String: FaberValor]? {
    if case .tabula(let m) = v { return m }
    return nil
}
func faberValorD(_ v: FaberValor) -> Date? {
    switch v {
    case .instans(let i): return Date(timeIntervalSince1970: Double(i.sec))
    // A text payload converts: the ISO-8601 parse, like `textus ↦ instans`.
    case .textus(let s): return faberInstansParse(s)
    default: return nil
    }
}
func faberValorSizedD(_ v: FaberValor, _ digits: Int) -> FaberSizedInstans? {
    switch v {
    case .instans(let i): return i.truncated(toDigits: digits)
    case .textus(let s): return faberSizedInstansParse(s, digits)
    default: return nil
    }
}
func faberValorSizedD3(_ v: FaberValor) -> FaberSizedInstans? { faberValorSizedD(v, 3) }
func faberValorSizedD6(_ v: FaberValor) -> FaberSizedInstans? { faberValorSizedD(v, 6) }
func faberValorSizedD9(_ v: FaberValor) -> FaberSizedInstans? { faberValorSizedD(v, 9) }
func faberValorIsNihil(_ v: FaberValor) -> Bool { if case .nihil = v { return true }; return false }
func faberValorIsN(_ v: FaberValor) -> Bool { if case .numerus = v { return true }; if case .magnus = v { return true }; return false }
func faberValorIsF(_ v: FaberValor) -> Bool { if case .fractus = v { return true }; return false }
func faberValorIsS(_ v: FaberValor) -> Bool { if case .textus = v { return true }; return false }
func faberValorIsB(_ v: FaberValor) -> Bool { if case .bivalens = v { return true }; return false }
func faberValorIsL(_ v: FaberValor) -> Bool { if case .lista = v { return true }; return false }
func faberValorIsM(_ v: FaberValor) -> Bool { if case .tabula = v { return true }; return false }
func faberValorIsD(_ v: FaberValor) -> Bool { if case .instans = v { return true }; return false }
let faberInstansFormat: ISO8601DateFormatter = {
    let f = ISO8601DateFormatter()
    f.formatOptions = [.withInternetDateTime]
    return f
}()
let faberInstansFormatFull: ISO8601DateFormatter = {
    let f = ISO8601DateFormatter()
    f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    return f
}()
func faberInstansParse(_ s: String) -> Date? {
    guard let d = faberInstansFormatFull.date(from: s) ?? faberInstansFormat.date(from: s) else {
        return nil
    }
    return Date(timeIntervalSince1970: floor(d.timeIntervalSince1970))
}
func faberInstansText(_ d: Date) -> String {
    faberInstansFormat.string(from: d)
}
struct FaberSizedInstans: Equatable, Hashable, Comparable, CustomStringConvertible {
    let sec: Int64
    let nsec: Int32
    let digits: Int
    init(sec: Int64, nsec: Int32, digits: Int) {
        self.sec = sec
        self.nsec = nsec
        self.digits = digits
    }
    static func == (lhs: FaberSizedInstans, rhs: FaberSizedInstans) -> Bool {
        lhs.sec == rhs.sec && lhs.nsec == rhs.nsec
    }
    func hash(into hasher: inout Hasher) {
        hasher.combine(sec)
        hasher.combine(nsec)
    }
    static func < (lhs: FaberSizedInstans, rhs: FaberSizedInstans) -> Bool {
        lhs.sec < rhs.sec || (lhs.sec == rhs.sec && lhs.nsec < rhs.nsec)
    }
    var description: String {
        digits > 0 ? faberSizedInstansText(self, digits) : faberInstansText(Date(timeIntervalSince1970: Double(sec)))
    }
    static func fromIntegerUnits<T: BinaryInteger>(_ units: T, _ unitsPerSecond: Int64, digits: Int) -> FaberSizedInstans {
        let wide = Int128(units)
        let ups = Int128(unitsPerSecond)
        if ups <= 1 { return FaberSizedInstans(sec: Int64(wide), nsec: 0, digits: digits) }
        let q = wide / ups
        let r = wide % ups
        let scale = Int128(1_000_000_000) / ups
        if r < 0 {
            return FaberSizedInstans(sec: Int64(q - 1), nsec: Int32((r + ups) * scale), digits: digits)
        }
        return FaberSizedInstans(sec: Int64(q), nsec: Int32(r * scale), digits: digits)
    }
    static func fromEpochUnits(_ value: Double, _ unitsPerSec: Int64, digits: Int) -> FaberSizedInstans {
        fromIntegerUnits(Int128(value), unitsPerSec, digits: digits)
    }
    var wholeSeconds: Int64 { sec }
    func truncated(toDigits digits: Int) -> FaberSizedInstans {
        let quantum: Int32 = digits == 3 ? 1_000_000 : (digits == 6 ? 1_000 : 1)
        return FaberSizedInstans(sec: sec, nsec: (nsec / quantum) * quantum, digits: digits)
    }
}
func faberInstansCompareValue(_ value: Date, _ digits: Int) -> FaberSizedInstans {
    FaberSizedInstans(sec: Int64(floor(value.timeIntervalSince1970)), nsec: 0, digits: 0)
}
func faberInstansCompareValue(_ value: FaberSizedInstans, _ digits: Int) -> FaberSizedInstans {
    if digits == 0 { return FaberSizedInstans(sec: value.sec, nsec: 0, digits: 0) }
    return value.truncated(toDigits: digits)
}
func faberSizedInstansParse(_ s: String, _ digits: Int) -> FaberSizedInstans? {
    var baseStr = s
    var subsecNanos: Int32 = 0
    if let tIdx = s.firstIndex(where: { $0 == "T" || $0 == "t" }),
       let dotIdx = s[tIdx...].firstIndex(of: ".") {
        var idx = s.index(after: dotIdx)
        var fracDigits: [Character] = []
        while idx < s.endIndex && s[idx].isASCII && s[idx].isNumber {
            if fracDigits.count < 9 { fracDigits.append(s[idx]) }
            idx = s.index(after: idx)
        }
        if fracDigits.isEmpty { return nil }
        while fracDigits.count < 9 { fracDigits.append("0") }
        guard let parsedSub = Int32(String(fracDigits)) else { return nil }
        subsecNanos = parsedSub
        baseStr = String(s[..<dotIdx]) + String(s[idx...])
    }
    guard let d = faberInstansFormat.date(from: baseStr) else { return nil }
    let sec = Int64(d.timeIntervalSince1970.rounded())
    let quantum: Int32 = digits == 3 ? 1_000_000 : (digits == 6 ? 1_000 : 1)
    let truncSub = (subsecNanos / quantum) * quantum
    return FaberSizedInstans(sec: sec, nsec: truncSub, digits: digits)
}
func faberSizedInstansText(_ v: FaberSizedInstans, _ digits: Int) -> String {
    var iso = faberInstansFormat.string(from: Date(timeIntervalSince1970: Double(v.sec)))
    let quantum: Int32 = digits == 3 ? 1_000_000 : (digits == 6 ? 1_000 : 1)
    var fracStr = String(v.nsec / quantum)
    if fracStr.count < digits {
        fracStr = String(repeating: "0", count: digits - fracStr.count) + fracStr
    }
    if iso.hasSuffix("Z") { iso.removeLast() }
    return iso + "." + fracStr + "Z"
}
func faberSizedInstansFormat(_ value: FaberSizedInstans, _ preset: String) -> String {
    let iso = value.digits > 0
        ? faberSizedInstansText(value, value.digits)
        : faberInstansText(Date(timeIntervalSince1970: Double(value.sec)))
    switch preset {
    case "date": return String(iso.prefix(while: { $0 != "T" }))
    case "time":
        guard let marker = iso.firstIndex(of: "T") else { return "" }
        return String(iso[iso.index(after: marker)...].prefix(8))
    default: return iso
    }
}

#if canImport(Darwin)
import func Darwin.fputs
import var Darwin.stderr
import func Darwin.exit
#else
import func Glibc.fputs
import var Glibc.stderr
import func Glibc.exit
#endif

func faberFail(_ message: String, _ status: Int32) -> Never {
    fputs("error: \(message)\n", stderr)
    exit(status)
}
func faberFailOr<T>(_ message: String, _ status: Int32) -> T {
    faberFail(message, status)
}
func faberWindowBounds<S: FixedWidthInteger, E: FixedWidthInteger>(
    _ lo: S, _ end: E, inclusive: Bool, _ count: Int, _ kind: String
) -> Range<Int> {
    if lo < 0 || end < 0 { faberFail("expected non-negative integer index", 70) }
    if let lo = Int(exactly: lo), let wideEnd = Int(exactly: end) {
        let added = wideEnd.addingReportingOverflow(1)
        let hi = inclusive ? added.partialValue : wideEnd
        if !(inclusive && added.overflow), lo <= hi, hi <= count {
            return lo..<hi
        }
    }
    faberFail("\(kind) range \(lo)‥\(inclusive ? faberWindowEndSuccessor(end) : String(end)) outside 0‥\(count)", 70)
}
func faberWindowStep<S: BinaryInteger>(_ step: S, _ count: Int) -> Int {
    min(Int(exactly: step) ?? Int.max, max(1, count))
}
private func faberWindowEndSuccessor<S: BinaryInteger>(_ value: S) -> String {
    var digits = Array(String(value).utf8)
    var index = digits.count - 1
    while index >= 0 {
        if digits[index] == 57 {
            digits[index] = 48
            index -= 1
        } else {
            digits[index] += 1
            return String(decoding: digits, as: UTF8.self)
        }
    }
    return "1" + String(decoding: digits, as: UTF8.self)
}
private let faberAbortClassTable: [String: Int32] = [
    "ERR001": 66,
    "ERR002": 77,
    "ERR003": 74,
    "ERR004": 74,
    "ERR005": 70,
    "ERR006": 73,
    "ERR007": 75,
    "ERR008": 69,
    "ERR009": 74,
    "ERR010": 73,
    "ERR011": 74,
    "ERR012": 74,
    "ERR013": 70,
    "ERR014": 69,
    "ERR015": 75,
]
private let faberWhitespace: Set<UInt32> = [
    0x9, 0xA, 0xB, 0xC, 0xD, 0x20, 0x85, 0xA0, 0x1680, 0x2000, 0x2001, 0x2002, 0x2003, 0x2004, 0x2005, 0x2006, 0x2007, 0x2008, 0x2009, 0x200A, 0x2028, 0x2029, 0x202F, 0x205F, 0x3000
]
private func faberAbortClass(_ message: String) -> Int32 {
    var code = ""
    for scalar in message.unicodeScalars {
        if faberWhitespace.contains(scalar.value) {
            return faberAbortClassTable[code] ?? 70
        }
        code.append(String(scalar))
    }
    return 70
}
func faberAbort(_ message: String) -> Never {
    fputs("abort: \(message)\n", stderr)
    exit(faberAbortClass(message))
}
extension Optional {
    var faberUnwrapped: Wrapped {
        get {
            guard let unwrapped = self else { faberAbort("unwrap of none") }
            return unwrapped
        }
        _modify {
            guard self != nil else { faberAbort("unwrap of none") }
            yield &self!
        }
    }
    var faberMapValue: Wrapped {
        get {
            guard let unwrapped = self else { faberFail("map missing key", 70) }
            return unwrapped
        }
        _modify {
            guard self != nil else { faberFail("map missing key", 70) }
            yield &self!
        }
    }
}
extension Array {
    subscript(faberChecked index: Int) -> Element {
        get {
            guard index >= 0 && index < count else { faberFail("array index out of bounds", 70) }
            return self[index]
        }
        _modify {
            guard index >= 0 && index < count else { faberFail("array index out of bounds", 70) }
            yield &self[index]
        }
    }
    subscript(faberChecked index: Int128) -> Element {
        get {
            guard let i = Int(exactly: index), i >= 0 && i < count else { faberFail("array index out of bounds", 70) }
            return self[i]
        }
        _modify {
            guard let i = Int(exactly: index), i >= 0 && i < count else { faberFail("array index out of bounds", 70) }
            yield &self[i]
        }
    }
}

import FaberRuntime





let PRIVACY_URL: String = "x-apple.systempreferences:com.apple.preference.security?Privacy_AllFiles"

let NOTIFICATIONS_URL: String = "x-apple.systempreferences:com.apple.Notifications-Settings.extension"

let SNOOZE_SECONDS: Double = Double(7200.0)

class AppState {
    var home: String
    var config_path: String
    var config: Config.DiskwatchConfig
    var config_problem: String?
    var trend: Disk.DiskTrend
    var alerts: Disk.DiskAlerts
    var history: Growth.GrowthHistory
    var alerter: Growth.GrowthAlerter
    var last_sample: Disk.DiskSample?
    var last_snapshot: Apple.IndexSnapshot?
    var folders_read: Int
    var snoozed_until: Double?
    var usage_dismissed: Bool
    var full_dismissed: Bool

    init(home p_home: String, config_path p_config_path: String, config p_config: Config.DiskwatchConfig, config_problem p_config_problem: String?, trend p_trend: Disk.DiskTrend, alerts p_alerts: Disk.DiskAlerts, history p_history: Growth.GrowthHistory, alerter p_alerter: Growth.GrowthAlerter, last_sample p_last_sample: Disk.DiskSample?, last_snapshot p_last_snapshot: Apple.IndexSnapshot?, folders_read p_folders_read: Int, snoozed_until p_snoozed_until: Double?, usage_dismissed p_usage_dismissed: Bool, full_dismissed p_full_dismissed: Bool) {
        self.home = p_home
        self.config_path = p_config_path
        self.config = p_config
        self.config_problem = p_config_problem
        self.trend = p_trend
        self.alerts = p_alerts
        self.history = p_history
        self.alerter = p_alerter
        self.last_sample = p_last_sample
        self.last_snapshot = p_last_snapshot
        self.folders_read = p_folders_read
        self.snoozed_until = p_snoozed_until
        self.usage_dismissed = p_usage_dismissed
        self.full_dismissed = p_full_dismissed
    }
}

extension AppState: CustomStringConvertible {
    var description: String { return "AppState { home = \(String(reflecting: self.home)), config_path = \(String(reflecting: self.config_path)), config = \(String(describing: self.config)), config_problem = \((self.config_problem.map { String(reflecting: $0) } ?? "none")), trend = \(String(describing: self.trend)), alerts = \(String(describing: self.alerts)), history = \(String(describing: self.history)), alerter = \(String(describing: self.alerter)), last_sample = \((self.last_sample.map { String(describing: $0) } ?? "none")), last_snapshot = \((self.last_snapshot.map { String(describing: $0) } ?? "none")), folders_read = \(String(describing: self.folders_read)), snoozed_until = \((self.snoozed_until.map { faberFractus64($0) } ?? "none")), usage_dismissed = \((self.usage_dismissed ? "true" : "false")), full_dismissed = \((self.full_dismissed ? "true" : "false")) }" }
}

class DiskSampleMsg {
    var st: AppState
    var time: Double
    var total: Int
    var available: Int

    init(st p_st: AppState, time p_time: Double, total p_total: Int, available p_available: Int) {
        self.st = p_st
        self.time = p_time
        self.total = p_total
        self.available = p_available
    }
}

extension DiskSampleMsg: CustomStringConvertible {
    var description: String { return "DiskSampleMsg { st = \(String(describing: self.st)), time = \(faberFractus64(self.time)), total = \(String(describing: self.total)), available = \(String(describing: self.available)) }" }
}

class IndexReportMsg {
    var st: AppState
    var rows: [String]

    init(st p_st: AppState, rows p_rows: [String]) {
        self.st = p_st
        self.rows = p_rows
    }
}

extension IndexReportMsg: CustomStringConvertible {
    var description: String { return "IndexReportMsg { st = \(String(describing: self.st)), rows = \(("[" + self.rows.map { String(reflecting: $0) }.joined(separator: ", ") + "]")) }" }
}

class ProgressMsg {
    var st: AppState
    var folders: Int

    init(st p_st: AppState, folders p_folders: Int) {
        self.st = p_st
        self.folders = p_folders
    }
}

extension ProgressMsg: CustomStringConvertible {
    var description: String { return "ProgressMsg { st = \(String(describing: self.st)), folders = \(String(describing: self.folders)) }" }
}

class MenuActionMsg {
    var st: AppState
    var action: String
    var payload: String

    init(st p_st: AppState, action p_action: String, payload p_payload: String) {
        self.st = p_st
        self.action = p_action
        self.payload = p_payload
    }
}

extension MenuActionMsg: CustomStringConvertible {
    var description: String { return "MenuActionMsg { st = \(String(describing: self.st)), action = \(String(reflecting: self.action)), payload = \(String(reflecting: self.payload)) }" }
}

class HudClosedMsg {
    var st: AppState
    var slot: String

    init(st p_st: AppState, slot p_slot: String) {
        self.st = p_st
        self.slot = p_slot
    }
}

extension HudClosedMsg: CustomStringConvertible {
    var description: String { return "HudClosedMsg { st = \(String(describing: self.st)), slot = \(String(reflecting: self.slot)) }" }
}

class LoadedConfig {
    var path: String
    var config: Config.DiskwatchConfig
    var problem: String?

    init(path p_path: String, config p_config: Config.DiskwatchConfig, problem p_problem: String?) {
        self.path = p_path
        self.config = p_config
        self.problem = p_problem
    }
}

extension LoadedConfig: CustomStringConvertible {
    var description: String { return "LoadedConfig { path = \(String(reflecting: self.path)), config = \(String(describing: self.config)), problem = \((self.problem.map { String(reflecting: $0) } ?? "none")) }" }
}

func default_config_path(home p_home: String) -> String {
    let l_env_path: String? = Apple.env("DISKWATCH_CONFIG")
    if (l_env_path != nil) {
        if (l_env_path!.unicodeScalars.count > 0) {
            return Config.expand_path(l_env_path!, p_home)
        }

    }

    return "\(p_home)/.config/diskwatch/config.toml"
}

func resolve_config_paths(c p_c: Config.DiskwatchConfig) -> Config.DiskwatchConfig {
    let l_volume: String = Apple.resolve_path(p_c.volume)
    var l_resolved_roots: [String] = []
    for l_r in p_c.roots {
        l_resolved_roots.append(Apple.resolve_path(l_r))
    }

    var l_resolved_whole: [String] = []
    for l_w in p_c.whole {
        l_resolved_whole.append(Apple.resolve_path(l_w))
    }

    return Config.DiskwatchConfig(volume: l_volume, sample_interval: p_c.sample_interval, warn_percents: p_c.warn_percents, critical_percent: p_c.critical_percent, rearm_margin: p_c.rearm_margin, full_warn: p_c.full_warn, full_critical: p_c.full_critical, roots: l_resolved_roots, whole: l_resolved_whole, growth_rules: p_c.growth_rules, idle_age: p_c.idle_age, idle_count: p_c.idle_count)
}

func load_config(home p_home: String) -> LoadedConfig {
    let l_path: String = default_config_path(home: p_home)
    let l_content: String? = Apple.read_text(l_path)
    if (l_content == nil) {
        let l_fallback: Config.DiskwatchConfig = resolve_config_paths(c: Config.defaults(p_home))
        return LoadedConfig(path: l_path, config: l_fallback, problem: nil)
    }

    do {
        repeat {
            let l_parsed: Config.DiskwatchConfig = resolve_config_paths(c: try Config.parse_config(l_content!, p_home))
            return LoadedConfig(path: l_path, config: l_parsed, problem: nil)
        } while true

    } catch {
        let l_err = FaberRuntimeError.message(from: error)
        let l_fallback: Config.DiskwatchConfig = resolve_config_paths(c: Config.defaults(p_home))
        return LoadedConfig(path: l_path, config: l_fallback, problem: "\(l_err)")
    }
}

func severity_name(sev p_sev: Int) -> String {
    if (p_sev == Disk.SEVERITY_CRITICAL) {
        return "critical"
    }

    if (p_sev == Disk.SEVERITY_WARNING) {
        return "warning"
    }

    return "normal"
}

func severity_symbol(sev p_sev: Int) -> String {
    if (p_sev == Disk.SEVERITY_CRITICAL) {
        return "exclamationmark.triangle.fill"
    }

    return "internaldrive"
}

func format_percent(pct p_pct: Double) -> String {
    let l_whole: Int = ({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })(p_pct)
    return "\(l_whole)%"
}

func format_percent_1dp(pct p_pct: Double) -> String {
    let l_tenths: Int = ({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })((p_pct * 10.0))
    let l_whole: Int = faberXStore(faberXDiv(Int128(l_tenths), 10), Int.self, "i64", "expression result", "")
    let l_frac: Int = faberXStore(faberXMod(Int128(l_tenths), 10), Int.self, "i64", "expression result", "")
    return "\(l_whole).\(l_frac)%"
}

func format_gb_per_min(bytes_per_sec p_bytes_per_sec: Double) -> String {
    let l_gb_min: Double = Double(((p_bytes_per_sec * 60.0) / 1000000000.0))
    let l_tenths: Int = ({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })((l_gb_min * 10.0))
    let l_whole: Int = faberXStore(faberXDiv(Int128(l_tenths), 10), Int.self, "i64", "expression result", "")
    let l_frac: Int = faberXStore(faberXMod(Int128(l_tenths), 10), Int.self, "i64", "expression result", "")
    return "\(l_whole).\(l_frac) GB/min"
}

func max_window(rules p_rules: [Config.GrowthRule]) -> Double {
    var l_best: Double = Double(3600.0)
    for l_r in p_rules {
        if (l_r.window > l_best) {
            l_best = l_r.window
        }

    }

    return l_best
}

func is_snoozed(st p_st: AppState, now p_now: Double) -> Bool {
    let l_until: Double? = p_st.snoozed_until
    if (l_until == nil) {
        return false
    }

    return (l_until! > p_now)
}

func overall_severity(st p_st: AppState) -> Int {
    var l_sev: Int = p_st.alerts.full_severity
    let l_samp: Disk.DiskSample? = p_st.last_sample
    if (l_samp != nil) {
        let l_pct: Double = Double(Disk.sample_percent_used(l_samp!))
        if (l_pct >= p_st.config.critical_percent) {
            return Disk.SEVERITY_CRITICAL
        }

        for l_w in p_st.config.warn_percents {
            if ((l_pct >= l_w) && (l_sev < Disk.SEVERITY_WARNING)) {
                l_sev = Disk.SEVERITY_WARNING
            }

        }

    }

    return l_sev
}

func update_status_button(st p_st: AppState) {
    let l_sev: Int = overall_severity(st: p_st)
    let l_samp: Disk.DiskSample? = p_st.last_sample
    var l_title: String = " --"
    if (l_samp != nil) {
        let l_pct: Double = Double(Disk.sample_percent_used(l_samp!))
        l_title = " \(format_percent(pct: l_pct))"
    }

    Apple.set_button(severity_symbol(sev: l_sev), l_title, severity_name(sev: l_sev))
}

func handle_disk_sample(st p_st: inout AppState, sample p_sample: Disk.DiskSample) {
    let l_total: Int = p_sample.total
    let l_available: Int = p_sample.available
    let l_pct: Double = Double(Disk.sample_percent_used(p_sample))
    Disk.trend_add(&p_st.trend, p_sample)
    let l_ttf: Double? = Disk.trend_time_to_full(p_st.trend)
    let l_events: Disk.DiskEvents = Disk.alerts_update(&p_st.alerts, l_pct, l_ttf)
    p_st.last_sample = Disk.DiskSample(time: p_sample.time, total: l_total, available: l_available)
    let l_wc: Double? = l_events.warn_crossed
    if (l_wc != nil) {
        let l_level: Double = Double(l_wc!)
        let l_title: String = "Disk \(format_percent(pct: l_level)) full"
        let l_body: String = "\(Growth.format_bytes(l_available)) free of \(Growth.format_bytes(l_total))"
        Apple.notify_post("disk-warn-\(({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })(l_level))", l_title, l_body, "")
    }

    if l_events.usage_critical {
        if l_events.usage_critical_started {
            p_st.usage_dismissed = false
            let l_title: String = "Disk critically full (\(format_percent(pct: l_pct)))"
            let l_body: String = "Only \(Growth.format_bytes(l_available)) free of \(Growth.format_bytes(l_total))"
            Apple.notify_post("disk-critical", l_title, l_body, "")
        }

        if !p_st.usage_dismissed {
            let l_title: String = "Disk \(format_percent(pct: l_pct)) full"
            let l_detail: String = "Only \(Growth.format_bytes(l_available)) free of \(Growth.format_bytes(l_total))"
            Apple.hud_show("usage", l_title, l_detail)
        }

    } else {
        p_st.usage_dismissed = false
        Apple.hud_hide("usage")
    }

    if (l_events.full_severity == Disk.SEVERITY_CRITICAL) {
        if l_events.full_rose {
            p_st.full_dismissed = false
            let l_eta: String = if (l_ttf != nil) {
                Growth.format_duration(l_ttf!)
            } else {
                "soon"
            }

            let l_title: String = "Disk filling rapidly — full in \(l_eta)"
            let l_body: String = "\(Growth.format_bytes(l_available)) free right now"
            Apple.notify_post("disk-full-critical", l_title, l_body, "")
        }

        if !p_st.full_dismissed {
            let l_eta: String = if (l_ttf != nil) {
                Growth.format_duration(l_ttf!)
            } else {
                "soon"
            }

            let l_title: String = "Disk full in \(l_eta)"
            let l_detail: String = "\(Growth.format_bytes(l_available)) free — sustained fill rate"
            Apple.hud_show("full", l_title, l_detail)
        }

    } else {
        p_st.full_dismissed = false
        Apple.hud_hide("full")
        if ((l_events.full_severity == Disk.SEVERITY_WARNING) && l_events.full_rose) {
            let l_eta: String = if (l_ttf != nil) {
                Growth.format_duration(l_ttf!)
            } else {
                "soon"
            }

            let l_title: String = "Disk filling fast — full in \(l_eta)"
            let l_body: String = "\(Growth.format_bytes(l_available)) free right now"
            Apple.notify_post("disk-full-warn", l_title, l_body, "")
        }

    }

    update_status_button(st: p_st)
}

func handle_index_report(st p_st: inout AppState, snap p_snap: Apple.IndexSnapshot) {
    let l_now: Double = Double(Apple.now_secs())
    let l_folders: Int = p_snap.folders
    var l_sizes: [String: Int] = [:]
    var l_unit_paths: [String] = []
    for l_u in p_snap.units {
        l_sizes[l_u.path] = l_u.bytes
        l_unit_paths.append(l_u.path)
    }

    p_st.folders_read = l_folders
    Growth.history_record(&p_st.history, l_now, l_sizes)
    if !is_snoozed(st: p_st, now: l_now) {
        let l_cands: [Growth.GrowthCandidate] = Growth.history_candidates(p_st.history, p_st.config.growth_rules, l_unit_paths)
        let l_alerts: [Growth.GrowthAlert] = Growth.alerter_fire(&p_st.alerter, l_cands, l_now)
        let l_total: Int = l_alerts.count
        if (l_total > 0) {
            let l_limit: Int = if (l_total < 3) {
                l_total
            } else {
                3
            }

            for l_i in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(0, l_limit, Int128(1))) {
                let l_a: Growth.GrowthAlert = l_alerts[faberChecked: l_i]
                let l_short: String = Growth.format_path(l_a.path, p_st.home)
                let l_title: String = "Folder grew by \(Growth.format_bytes(l_a.bytes)) in \(Growth.format_duration(l_a.rule.window))"
                Apple.notify_post("growth-\(l_a.path)", l_title, l_short, l_a.path)
            }

            if (l_total > 3) {
                let l_extra: Int = faberXStore(faberXSubWide(Int128(l_total), 3), Int.self, "i64", "declaration of `extra`", "")
                let l_title: String = "\(l_extra) more folders grew rapidly"
                Apple.notify_post("growth-overflow", l_title, "Open Diskwatch from the menu bar to inspect them.", "")
            }

        }

    }

    p_st.last_snapshot = p_snap
}

func append_growth_section(items p_items: inout [Apple.MenuItem], st p_st: AppState, heading p_heading: String, window p_window: Double) {
    p_items.append(Apple.menu_header(p_heading))
    let l_top: [Growth.TopGrower] = Growth.history_top(p_st.history, p_window, 5)
    if (l_top.count == 0) {
        p_items.append(Apple.menu_label("None", false, true))
        return
    }

    for l_g in l_top {
        let l_amount: String = "+\(Growth.format_bytes(l_g.bytes))"
        let l_label: String = Growth.short_label(l_g.path, p_st.home)
        p_items.append(Apple.menu_reveal(l_amount, l_label, "", l_g.path))
    }

}

func append_idle_section(items p_items: inout [Apple.MenuItem], st p_st: AppState, now p_now: Double) {
    let l_days: Int = ({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 14 }; return Int(t) })((p_st.config.idle_age / 86400.0))
    p_items.append(Apple.menu_header("Idle build folders (\(l_days)+ days)"))
    let l_snap: Apple.IndexSnapshot? = p_st.last_snapshot
    if (l_snap == nil) {
        p_items.append(Apple.menu_label("Scanning…", false, true))
        return
    }

    let l_idle: [Apple.UnitRow] = Growth.pick_idle_builds(l_snap!.units, p_now, p_st.config.idle_age, p_st.config.idle_count)
    if (l_idle.count == 0) {
        p_items.append(Apple.menu_label("None", false, true))
        return
    }

    for l_u in l_idle {
        let l_age_days: Int = ({ (v: Double) -> Int in let t = v.rounded(.towardZero); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })(((p_now - l_u.newest) / 86400.0))
        let l_amount: String = Growth.format_bytes(l_u.bytes)
        let l_label: String = Growth.short_label(l_u.path, p_st.home)
        p_items.append(Apple.menu_reveal(l_amount, l_label, " (\(l_age_days)d)", l_u.path))
    }

}

func append_root_warnings(items p_items: inout [Apple.MenuItem], st p_st: AppState) {
    let l_snap: Apple.IndexSnapshot? = p_st.last_snapshot
    if (l_snap == nil) {
        return
    }

    var l_denied: [String] = []
    for l_rs in l_snap!.root_states {
        if (l_rs.state == "denied") {
            l_denied.append(l_rs.root)
        }

    }

    if (l_denied.count == 0) {
        return
    }

    p_items.append(Apple.menu_separator())
    p_items.append(Apple.menu_header("Full Disk Access needed"))
    for l_root in l_denied {
        p_items.append(Apple.menu_label(Growth.format_path(l_root, p_st.home), false, true))
    }

    p_items.append(Apple.menu_action("Open Privacy & Security Settings…", "open_privacy", "", "", "", true))
}

func build_menu(st p_st: AppState) -> [Apple.MenuItem] {
    let l_now: Double = Double(Apple.now_secs())
    var l_items: [Apple.MenuItem] = []
    let l_samp: Disk.DiskSample? = p_st.last_sample
    if (l_samp != nil) {
        let l_pct: Double = Double(Disk.sample_percent_used(l_samp!))
        let l_summary: String = "\(Growth.format_bytes(l_samp!.available)) free of \(Growth.format_bytes(l_samp!.total)) (\(format_percent_1dp(pct: l_pct)) used)"
        l_items.append(Apple.menu_label(l_summary, true, false))
        let l_rate: Double? = Disk.trend_fill_rate(p_st.trend, p_st.trend.short_window)
        let l_ttf: Double? = Disk.trend_time_to_full(p_st.trend)
        if ((l_rate != nil) && (l_rate! > 100000.0)) {
            if (l_ttf != nil) {
                l_items.append(Apple.menu_label("Filling at \(format_gb_per_min(bytes_per_sec: l_rate!)) — full in \(Growth.format_duration(l_ttf!))", false, false))
            } else {
                l_items.append(Apple.menu_label("Filling at \(format_gb_per_min(bytes_per_sec: l_rate!))", false, false))
            }

        }

    } else {
        l_items.append(Apple.menu_label("Reading disk space…", true, false))
    }

    let l_problem: String? = p_st.config_problem
    if (l_problem != nil) {
        l_items.append(Apple.menu_separator())
        l_items.append(Apple.menu_label("Config error (using defaults): \(l_problem!)", false, false))
    }

    if !Apple.notify_allowed() {
        l_items.append(Apple.menu_separator())
        l_items.append(Apple.menu_action("Notifications are off — Open Settings…", "open_notifications", "", "", "", true))
    }

    let l_snap: Apple.IndexSnapshot? = p_st.last_snapshot
    if ((l_snap == nil) || !l_snap!.live) {
        l_items.append(Apple.menu_separator())
        l_items.append(Apple.menu_label("Indexing folders… (\(p_st.folders_read) read)", false, false))
    }

    append_root_warnings(items: &l_items, st: p_st)
    l_items.append(Apple.menu_separator())
    append_growth_section(items: &l_items, st: p_st, heading: "Growing (last 5 min)", window: 300.0)
    l_items.append(Apple.menu_separator())
    append_growth_section(items: &l_items, st: p_st, heading: "Growing (last 1 h)", window: 3600.0)
    l_items.append(Apple.menu_separator())
    append_idle_section(items: &l_items, st: p_st, now: l_now)
    l_items.append(Apple.menu_separator())
    if is_snoozed(st: p_st, now: l_now) {
        let l_until: Double = Double((p_st.snoozed_until ?? l_now))
        let l_clock: String = Apple.format_clock_time(l_until)
        l_items.append(Apple.menu_action("Resume growth alerts (snoozed until \(l_clock))", "resume", "", "", "", true))
    } else {
        l_items.append(Apple.menu_action("Snooze growth alerts for 2 hours", "snooze", "", "", "", true))
    }

    l_items.append(Apple.menu_action("Rescan folders now", "rescan", "", "", "r", true))
    l_items.append(Apple.menu_separator())
    l_items.append(Apple.menu_action("Quit Diskwatch", "quit", "", "", "q", true))
    return l_items
}

func __answer_0() -> AppState {
    Apple.set_policy("accessory")
    let l_home: String = Apple.home_dir()
    let l_loaded: LoadedConfig = load_config(home: l_home)
    let l_keep: Double = Double(max_window(rules: l_loaded.config.growth_rules))
    let l_st: AppState = AppState(home: l_home, config_path: l_loaded.path, config: l_loaded.config, config_problem: l_loaded.problem, trend: Disk.new_disk_trend(), alerts: Disk.new_disk_alerts(l_loaded.config), history: Growth.new_growth_history(l_keep), alerter: Growth.new_growth_alerter(l_loaded.config.growth_rules), last_sample: nil, last_snapshot: nil, folders_read: 0, snoozed_until: nil, usage_dismissed: false, full_dismissed: false)
    update_status_button(st: l_st)
    let l_init_problem: String? = l_loaded.problem
    if (l_init_problem != nil) {
        Apple.notify_post("config-error", "Diskwatch config error — using defaults", l_init_problem!, l_loaded.path)
    }

    Apple.index_start(l_loaded.config.roots, l_loaded.config.whole, "index-v1.json")
    Apple.start_timer(l_loaded.config.sample_interval)
    Apple.request_volume_space(l_loaded.config.volume)
    Apple.index_request_report()
    return l_st
}

func __answer_1(st p_st: AppState) {
    Apple.request_volume_space(p_st.config.volume)
    Apple.index_request_report()
}

func __answer_2(msg p_msg: inout DiskSampleMsg) {
    let l_sample: Disk.DiskSample = Disk.DiskSample(time: p_msg.time, total: p_msg.total, available: p_msg.available)
    handle_disk_sample(st: &p_msg.st, sample: l_sample)
}

func __answer_3(msg p_msg: inout IndexReportMsg) {
    let l_snap: Apple.IndexSnapshot = Apple.decode_index_snapshot(p_msg.rows)
    handle_index_report(st: &p_msg.st, snap: l_snap)
}

func __answer_4(msg p_msg: inout ProgressMsg) {
    p_msg.st.folders_read = p_msg.folders
}

func __answer_5(st p_st: AppState) {
    let l_items: [Apple.MenuItem] = build_menu(st: p_st)
    Apple.set_menu(l_items)
}

func __answer_6(msg p_msg: inout MenuActionMsg) {
    let l_act: String = p_msg.action
    if (l_act == "reveal") {
        Apple.reveal(p_msg.payload)
    } else if (l_act == "open_privacy") {
        Apple.open_url(PRIVACY_URL)
    } else if (l_act == "open_notifications") {
        Apple.open_url(NOTIFICATIONS_URL)
    } else if (l_act == "snooze") {
        p_msg.st.snoozed_until = (Apple.now_secs() + SNOOZE_SECONDS)
    } else if (l_act == "resume") {
        p_msg.st.snoozed_until = nil
    } else if (l_act == "rescan") {
        Apple.index_rescan()
    } else if (l_act == "quit") {
        Apple.quit()
    }

}

func __answer_7(msg p_msg: inout HudClosedMsg) {
    if (p_msg.slot == "usage") {
        p_msg.st.usage_dismissed = true
    } else if (p_msg.slot == "full") {
        p_msg.st.full_dismissed = true
    }

}

func __answer_8(st p_st: AppState) {
    _ = p_st.folders_read
    Apple.index_save_now()
}

func __answer_9(path p_path: String) -> String {
    let l_home: String = Apple.home_dir()
    let l_resolved: String = Config.expand_path(p_path, l_home)
    let l_text: String? = Apple.read_text(l_resolved)
    if (l_text == nil) {
        return "ERR: cannot read \(l_resolved)"
    }

    do {
        repeat {
            _ = try Config.parse_config(l_text!, l_home)
            return "OK"
        } while true

    } catch {
        let l_err = FaberRuntimeError.message(from: error)
        return "ERR: \(l_err)"
    }
}

func sort_units_desc(units p_units: [Apple.UnitRow]) -> [Apple.UnitRow] {
    var l_out: [Apple.UnitRow] = []
    for l_u in p_units {
        l_out.append(l_u)
    }

    let l_n: Int = l_out.count
    for l_i in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(0, l_n, Int128(1))) {
        var l_best: Int = l_i
        for l_j in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int128? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int128(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(faberXAddInt(l_i, 1), Int128(l_n), Int128(1))) {
            let l_a: Apple.UnitRow = l_out[faberChecked: l_j]
            let l_b: Apple.UnitRow = l_out[faberChecked: l_best]
            if ((l_a.bytes > l_b.bytes) || ((l_a.bytes == l_b.bytes) && ((l_a.path).unicodeScalars.lexicographicallyPrecedes((l_b.path).unicodeScalars)))) {
                l_best = faberXStore(Int128(l_j), Int.self, "i64", "assignment to `best`", "")
            }

        }

        if (l_best != l_i) {
            let l_tmp: Apple.UnitRow = l_out[faberChecked: l_i]
            l_out[faberChecked: l_i] = l_out[faberChecked: l_best]
            l_out[faberChecked: l_best] = l_tmp
        }

    }

    return l_out
}

func __answer_10() -> String {
    let l_home: String = Apple.home_dir()
    let l_loaded: LoadedConfig = load_config(home: l_home)
    let l_now: Double = Double(Apple.now_secs())
    var l_lines: [String] = []
    let l_report_problem: String? = l_loaded.problem
    if (l_report_problem != nil) {
        l_lines.append("Config warning (using defaults): \(l_report_problem!)")
        l_lines.append("")
    }

    let l_vol: Apple.VolumeSpace? = Apple.volume_space(l_loaded.config.volume)
    if (l_vol != nil) {
        let l_samp: Disk.DiskSample = Disk.DiskSample(time: l_vol!.time, total: l_vol!.total, available: l_vol!.available)
        let l_pct: Double = Double(Disk.sample_percent_used(l_samp))
        l_lines.append("Volume: \(l_loaded.config.volume)")
        l_lines.append("Space:  \(Growth.format_bytes(l_vol!.available)) free of \(Growth.format_bytes(l_vol!.total)) (\(format_percent_1dp(pct: l_pct)) used)")
    } else {
        l_lines.append("Volume: \(l_loaded.config.volume) (unavailable)")
    }

    l_lines.append("")
    let l_snap: Apple.IndexSnapshot = Apple.index_scan_sync(l_loaded.config.roots, l_loaded.config.whole, "index-v1.json")
    l_lines.append("Scanned \(l_snap.folders) folders (\(l_snap.units.count) units)")
    for l_rs in l_snap.root_states {
        if (l_rs.state != "ok") {
            l_lines.append("  [\(l_rs.state)] \(Growth.format_path(l_rs.root, l_home))")
        }

    }

    l_lines.append("")
    l_lines.append("Largest watched units:")
    let l_sorted: [Apple.UnitRow] = sort_units_desc(units: l_snap.units)
    let l_top_n: Int = if (l_sorted.count < 15) {
        l_sorted.count
    } else {
        15
    }

    for l_i in ({ faberFrom, faberTo, faberStep in if faberStep <= 0 { faberFail("range step must be positive", 70) }; return sequence(state: (cursor: Int128(faberFrom), done: false), next: { (state: inout (cursor: Int128, done: Bool)) -> Int? in if state.done || state.cursor >= Int128(faberTo) { return nil }; let value = Int(state.cursor); let (next, overflow) = state.cursor.addingReportingOverflow(faberStep); state.cursor = next; state.done = overflow; return value }) }(0, l_top_n, Int128(1))) {
        let l_u: Apple.UnitRow = l_sorted[faberChecked: l_i]
        l_lines.append("  \(Growth.format_bytes(l_u.bytes))  [\(l_u.kind)]  \(Growth.format_path(l_u.path, l_home))")
    }

    let l_days: Int = ({ (v: Double) -> Int in let t = v.rounded(.toNearestOrEven); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 14 }; return Int(t) })((l_loaded.config.idle_age / 86400.0))
    l_lines.append("")
    l_lines.append("Idle build folders (\(l_days)+ days):")
    let l_idle: [Apple.UnitRow] = Growth.pick_idle_builds(l_snap.units, l_now, l_loaded.config.idle_age, l_loaded.config.idle_count)
    if (l_idle.count == 0) {
        l_lines.append("  (none)")
    } else {
        for l_u in l_idle {
            let l_age_days: Int = ({ (v: Double) -> Int in let t = v.rounded(.towardZero); guard t.isFinite, t >= -9223372036854775808.0, t < 9223372036854775808.0 else { return 0 }; return Int(t) })(((l_now - l_u.newest) / 86400.0))
            l_lines.append("  \(Growth.format_bytes(l_u.bytes))  (\(l_age_days)d)  \(Growth.format_path(l_u.path, l_home))")
        }

    }

    return l_lines.joined(separator: "\n")
}

enum ConversioFault {
    case Failed(from: String, to: String)
    case OutOfRange(from: String, to: String)
}

extension ConversioFault: CustomStringConvertible {
    var description: String {
        switch self {
        case .Failed(let f0, let f1): return "ConversioFault.Failed { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        case .OutOfRange(let f0, let f1): return "ConversioFault.OutOfRange { from = \(String(reflecting: f0)), to = \(String(reflecting: f1)) }"
        }
    }
}

extension ConversioFault: Hashable {}

func faberInstallRoutes() {
    FaberSermo.installRoutes([
        "@ianzepp/diskwatch:check_config": { _opener in
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@ianzepp/diskwatch:check_config")
            return __answer_9(path: _arg)
        },
        "@ianzepp/diskwatch:disk_sample": { _opener in
            var _arg: DiskSampleMsg = try FaberSermo.decodeOpener(_opener, as: DiskSampleMsg.self, route: "@ianzepp/diskwatch:disk_sample")
            __answer_2(msg: &_arg)
            return nil
        },
        "@ianzepp/diskwatch:hud_closed": { _opener in
            var _arg: HudClosedMsg = try FaberSermo.decodeOpener(_opener, as: HudClosedMsg.self, route: "@ianzepp/diskwatch:hud_closed")
            __answer_7(msg: &_arg)
            return nil
        },
        "@ianzepp/diskwatch:index_progress": { _opener in
            var _arg: ProgressMsg = try FaberSermo.decodeOpener(_opener, as: ProgressMsg.self, route: "@ianzepp/diskwatch:index_progress")
            __answer_4(msg: &_arg)
            return nil
        },
        "@ianzepp/diskwatch:index_report": { _opener in
            var _arg: IndexReportMsg = try FaberSermo.decodeOpener(_opener, as: IndexReportMsg.self, route: "@ianzepp/diskwatch:index_report")
            __answer_3(msg: &_arg)
            return nil
        },
        "@ianzepp/diskwatch:init": { _opener in
            return __answer_0()
        },
        "@ianzepp/diskwatch:menu_action": { _opener in
            var _arg: MenuActionMsg = try FaberSermo.decodeOpener(_opener, as: MenuActionMsg.self, route: "@ianzepp/diskwatch:menu_action")
            __answer_6(msg: &_arg)
            return nil
        },
        "@ianzepp/diskwatch:menu_open": { _opener in
            let _arg: AppState = try FaberSermo.decodeOpener(_opener, as: AppState.self, route: "@ianzepp/diskwatch:menu_open")
            __answer_5(st: _arg)
            return nil
        },
        "@ianzepp/diskwatch:run_report": { _opener in
            return __answer_10()
        },
        "@ianzepp/diskwatch:tick": { _opener in
            let _arg: AppState = try FaberSermo.decodeOpener(_opener, as: AppState.self, route: "@ianzepp/diskwatch:tick")
            __answer_1(st: _arg)
            return nil
        },
        "@ianzepp/diskwatch:will_terminate": { _opener in
            let _arg: AppState = try FaberSermo.decodeOpener(_opener, as: AppState.self, route: "@ianzepp/diskwatch:will_terminate")
            __answer_8(st: _arg)
            return nil
        },
    ])
}

protocol FaberHost {
    func apple_app_quit() throws
    func apple_app_set_policy(_ arg: String) throws
    func apple_app_start_timer(_ arg: Double) throws
    func apple_fs_read_text(_ arg: String) throws -> [String]
    func apple_fs_request_volume_space(_ arg: String) throws
    func apple_fs_resolve_path(_ arg: String) throws -> String
    func apple_fs_volume_space(_ arg: String) throws -> [Int]
    func apple_macos_hud_hide(_ arg: String) throws
    func apple_macos_hud_show(_ arg: Apple.HudShow) throws
    func apple_macos_index_request_report() throws
    func apple_macos_index_rescan() throws
    func apple_macos_index_save_now() throws
    func apple_macos_index_scan_sync(_ arg: Apple.IndexInit) throws -> [String]
    func apple_macos_index_start(_ arg: Apple.IndexInit) throws
    func apple_macos_menubar_set_button(_ arg: Apple.StatusButton) throws
    func apple_macos_menubar_set_menu(_ arg: [Apple.MenuItem]) throws
    func apple_macos_workspace_open_url(_ arg: String) throws
    func apple_macos_workspace_reveal(_ arg: String) throws
    func apple_notify_is_allowed() throws -> Bool
    func apple_notify_post(_ arg: Apple.NotifyReq) throws
    func apple_os_env(_ arg: String) throws -> [String]
    func apple_os_format_clock_time(_ arg: Double) throws -> String
    func apple_os_home_dir() throws -> String
    func apple_os_log(_ arg: String) throws
    func apple_os_now_secs() throws -> Double
}

func installFaberHost(_ host: any FaberHost) {
    FaberSermo.hostDispatch = { route, _opener in
        switch route {
        case "@faberlang/apple:app/quit":
            try host.apple_app_quit()
            return nil
        case "@faberlang/apple:app/set_policy":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:app/set_policy")
            try host.apple_app_set_policy(_arg)
            return nil
        case "@faberlang/apple:app/start_timer":
            let _arg: Double = try FaberSermo.decodeOpener(_opener, as: Double.self, route: "@faberlang/apple:app/start_timer")
            try host.apple_app_start_timer(_arg)
            return nil
        case "@faberlang/apple:fs/read_text":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:fs/read_text")
            return try host.apple_fs_read_text(_arg)
        case "@faberlang/apple:fs/request_volume_space":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:fs/request_volume_space")
            try host.apple_fs_request_volume_space(_arg)
            return nil
        case "@faberlang/apple:fs/resolve_path":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:fs/resolve_path")
            return try host.apple_fs_resolve_path(_arg)
        case "@faberlang/apple:fs/volume_space":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:fs/volume_space")
            return try host.apple_fs_volume_space(_arg)
        case "@faberlang/apple:macos/hud/hide":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:macos/hud/hide")
            try host.apple_macos_hud_hide(_arg)
            return nil
        case "@faberlang/apple:macos/hud/show":
            let _arg: Apple.HudShow = try FaberSermo.decodeOpener(_opener, as: Apple.HudShow.self, route: "@faberlang/apple:macos/hud/show")
            try host.apple_macos_hud_show(_arg)
            return nil
        case "@faberlang/apple:macos/index/request_report":
            try host.apple_macos_index_request_report()
            return nil
        case "@faberlang/apple:macos/index/rescan":
            try host.apple_macos_index_rescan()
            return nil
        case "@faberlang/apple:macos/index/save_now":
            try host.apple_macos_index_save_now()
            return nil
        case "@faberlang/apple:macos/index/scan_sync":
            let _arg: Apple.IndexInit = try FaberSermo.decodeOpener(_opener, as: Apple.IndexInit.self, route: "@faberlang/apple:macos/index/scan_sync")
            return try host.apple_macos_index_scan_sync(_arg)
        case "@faberlang/apple:macos/index/start":
            let _arg: Apple.IndexInit = try FaberSermo.decodeOpener(_opener, as: Apple.IndexInit.self, route: "@faberlang/apple:macos/index/start")
            try host.apple_macos_index_start(_arg)
            return nil
        case "@faberlang/apple:macos/menubar/set_button":
            let _arg: Apple.StatusButton = try FaberSermo.decodeOpener(_opener, as: Apple.StatusButton.self, route: "@faberlang/apple:macos/menubar/set_button")
            try host.apple_macos_menubar_set_button(_arg)
            return nil
        case "@faberlang/apple:macos/menubar/set_menu":
            let _arg: [Apple.MenuItem] = try FaberSermo.decodeOpener(_opener, as: [Apple.MenuItem].self, route: "@faberlang/apple:macos/menubar/set_menu")
            try host.apple_macos_menubar_set_menu(_arg)
            return nil
        case "@faberlang/apple:macos/workspace/open_url":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:macos/workspace/open_url")
            try host.apple_macos_workspace_open_url(_arg)
            return nil
        case "@faberlang/apple:macos/workspace/reveal":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:macos/workspace/reveal")
            try host.apple_macos_workspace_reveal(_arg)
            return nil
        case "@faberlang/apple:notify/is_allowed":
            return try host.apple_notify_is_allowed()
        case "@faberlang/apple:notify/post":
            let _arg: Apple.NotifyReq = try FaberSermo.decodeOpener(_opener, as: Apple.NotifyReq.self, route: "@faberlang/apple:notify/post")
            try host.apple_notify_post(_arg)
            return nil
        case "@faberlang/apple:os/env":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:os/env")
            return try host.apple_os_env(_arg)
        case "@faberlang/apple:os/format_clock_time":
            let _arg: Double = try FaberSermo.decodeOpener(_opener, as: Double.self, route: "@faberlang/apple:os/format_clock_time")
            return try host.apple_os_format_clock_time(_arg)
        case "@faberlang/apple:os/home_dir":
            return try host.apple_os_home_dir()
        case "@faberlang/apple:os/log":
            let _arg: String = try FaberSermo.decodeOpener(_opener, as: String.self, route: "@faberlang/apple:os/log")
            try host.apple_os_log(_arg)
            return nil
        case "@faberlang/apple:os/now_secs":
            return try host.apple_os_now_secs()
        default:
            throw FaberSermoFault(kind: "unavailable", message: "unsupported ad route: \(route)")
        }
    }
}

