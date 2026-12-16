# Diskwatch (Faber Port)

A native macOS 15+ menubar app ported from `~/work/ianzepp/diskwatch` to **Faber → Swift** (`faber emit --package -t swift`), demonstrating single-target native Apple desktop development with a thin `FaberHost` platform shell.

## Architecture

Every piece of Diskwatch domain logic is authored in pure Faber (`src/*.fab`) and compiled directly to Swift (`host/Sources/DiskwatchApp/FaberDiskwatch.swift`), communicating with macOS exclusively over typed, compile-time checked Sermo routes (`@faberlang/apple:*` ↔ `@ianzepp/diskwatch:*`):

- `src/apple.fab` — Declarative `@faberlang/apple:*` host contracts (`answer ... external`), typed payloads (`StatusButton`, `MenuItem`, `NotifyReq`, `HudShow`, `IndexInit`, `IndexSnapshot`), and ergonomic wrappers.
- `src/config.fab` — Strict TOML parser, path expansion, validation, and default settings.
- `src/disk.fab` — Disk usage sampling, least-squares fill-rate trend, time-to-full estimator, and hysteresis alert latch.
- `src/growth.fab` — Per-unit size history, top growers over arbitrary windows, growth alert cooldowns, idle build folder picker, and Finder-style byte/duration/path formatting.
- `src/main.fab` — Application state machine, menu tree builder, HUD & notification orchestration, CLI `--check-config` and `--report`, served via `@ianzepp/diskwatch:*` routes.
- `host/Sources/DiskwatchApp/AppleHost.swift` — Thin macOS AppKit / UserNotifications / Foundation host conforming to the compiler-generated `protocol FaberHost`.
- `host/Sources/DiskwatchApp/IndexService.swift` — Darwin `getattrlistbulk` directory scanner + `FSEventStream` background index service.
- `host/Sources/DiskwatchApp/main.swift` — Bootstrap entrypoint wiring `faberInstallRoutes()` and `installFaberHost(host)`.

## Build & Run

```bash
chmod +x scripts/build-app.sh
./scripts/build-app.sh
```

This checks the Faber package, emits `FaberDiskwatch.swift`, builds the release binary with SwiftPM, assembles `dist/Diskwatch.app`, and verifies its code signature.

### CLI modes

```bash
# Validate a config file (parsed and validated in pure Faber)
dist/Diskwatch.app/Contents/MacOS/DiskwatchFaber --check-config config.example.toml

# Run a one-shot volume + directory index report
dist/Diskwatch.app/Contents/MacOS/DiskwatchFaber --report

# Launch the macOS menubar app
open dist/Diskwatch.app
```
