#!/bin/sh
set -eu

app="build/反转滚轮.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp Info.plist "$app/Contents/"
cp AppIcon.icns "$app/Contents/Resources/"
swiftc -Osize -target "$(uname -m)-apple-macosx13.0" WheelFlip.swift -o "$app/Contents/MacOS/WheelFlip"
codesign --force --sign - "$app"
