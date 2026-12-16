#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP="$ROOT/dist/Diskwatch.app"
SIGN_ID="${DISKWATCH_SIGN_ID:-Dictate Local Code Sign}"

# Prefer locally built faber (#65+) and faber-emit-swift if present, otherwise PATH / ~/.faber/bin.
FABER_BIN="${FABER_BIN:-}"
if [ -z "$FABER_BIN" ]; then
    if [ -x "/Users/ianzepp/repos/faberlang/lanes/faber-02/target/debug/faber" ]; then
        FABER_BIN="/Users/ianzepp/repos/faberlang/lanes/faber-02/target/debug/faber"
    elif [ -x "$HOME/.faber/bin/faber" ]; then
        FABER_BIN="$HOME/.faber/bin/faber"
    else
        FABER_BIN="$(command -v faber)"
    fi
fi

EMIT_SWIFT_DIR="${FABER_EMIT_SWIFT_DIR:-}"
if [ -z "$EMIT_SWIFT_DIR" ] && [ -x "/Users/ianzepp/repos/faberlang/lanes/faber-emit-swift-01/target/debug/faber-emit-swift" ]; then
    EMIT_SWIFT_DIR="/Users/ianzepp/repos/faberlang/lanes/faber-emit-swift-01/target/debug"
fi

if [ -n "$EMIT_SWIFT_DIR" ]; then
    export PATH="$EMIT_SWIFT_DIR:$PATH"
fi

echo "==> Checking Faber sources..."
(cd "$ROOT" && "$FABER_BIN" check src/main.fab)

echo "==> Emitting Swift from Faber package..."
(cd "$ROOT" && "$FABER_BIN" emit --package -t swift . -o host/Sources/DiskwatchApp/FaberDiskwatch.swift)

echo "==> Building release macOS binary with SwiftPM..."
(cd "$ROOT/host" && swift build -c release)

BINARY="$ROOT/host/.build/release/DiskwatchFaber"
if [ ! -x "$BINARY" ]; then
    echo "error: expected release binary at $BINARY" >&2
    exit 1
fi

echo "==> Assembling $APP..."
mkdir -p "$APP/Contents/MacOS"
cp "$BINARY" "$APP/Contents/MacOS/DiskwatchFaber"
cp "$ROOT/Info.plist" "$APP/Contents/Info.plist"

if security find-identity -v -p codesigning 2>/dev/null | grep -Fq "$SIGN_ID"; then
    echo "==> Signing with identity: $SIGN_ID"
    codesign --force --sign "$SIGN_ID" --identifier "com.ianzepp.diskwatch-faber" "$APP"
else
    echo "==> Signing ad-hoc (-)"
    codesign --force --sign - --identifier "com.ianzepp.diskwatch-faber" "$APP"
fi

codesign --verify --strict "$APP"
echo "==> Built and verified: $APP"
