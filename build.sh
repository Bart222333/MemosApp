#!/bin/bash
set -e
cd "$(dirname "$0")"
APP="build/Memos.app"
rm -rf build
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
swiftc -O -o "$APP/Contents/MacOS/Memos" Sources/main.swift -framework AppKit -framework WebKit
cp Info.plist "$APP/Contents/Info.plist"
cp Resources/AppIcon.icns "$APP/Contents/Resources/AppIcon.icns"
~/.config/codesigning/sign-local.sh "$APP"
echo "built $APP"
