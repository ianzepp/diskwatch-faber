import AppKit
import FaberRuntime
import Foundation

// Install compiled Faber routes (`@ianzepp/diskwatch:*`) and the Apple platform host (`@faberlang/apple:*`).
faberInstallRoutes()
let host = AppleHost()
installFaberHost(host)

let arguments = Array(CommandLine.arguments.dropFirst())

switch arguments.first {
case "--check-config":
    guard arguments.count == 2 else {
        FileHandle.standardError.write(Data("Usage: DiskwatchFaber --check-config CONFIG\n".utf8))
        exit(2)
    }
    do {
        let result = try FaberSermo.answer("@ianzepp/diskwatch:check_config", opener: arguments[1]) as? String ?? "ERR: empty response"
        if result == "OK" {
            print("Config is valid")
            exit(0)
        } else {
            FileHandle.standardError.write(Data("Config problem: \(result)\n".utf8))
            exit(1)
        }
    } catch {
        FileHandle.standardError.write(Data("Config check error: \(error)\n".utf8))
        exit(1)
    }

case "--report":
    do {
        let output = try FaberSermo.answer("@ianzepp/diskwatch:run_report") as? String ?? ""
        print(output)
        exit(0)
    } catch {
        FileHandle.standardError.write(Data("Report error: \(error)\n".utf8))
        exit(1)
    }

case "--notify-test":
    let notifier = HostNotifier()
    RunLoop.main.run(until: Date().addingTimeInterval(2))
    notifier.post(id: "test", title: "Diskwatch (Faber) test", body: "Notifications work.")
    RunLoop.main.run(until: Date().addingTimeInterval(3))
    hostLog("notification test done; allowed = \(notifier.allowed)")
    exit(0)

case nil:
    let app = NSApplication.shared
    app.delegate = host
    app.setActivationPolicy(.accessory)
    app.run()

default:
    FileHandle.standardError.write(Data("Usage: DiskwatchFaber [--check-config CONFIG | --report | --notify-test]\n".utf8))
    exit(2)
}
