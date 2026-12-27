#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

MODE="${1:-all}" # arm64 | universal | all
APP_NAME="Memos"
BUILD_DIR="$SCRIPT_DIR/build"
STAGE_DIR="$BUILD_DIR/stage"
MIN_MACOS="13.0"

mkdir -p "$BUILD_DIR" "$STAGE_DIR"

build_arch() {
    local arch="$1"
    echo "==> 编译 Release ($arch)..."
    swiftc -O -target "${arch}-apple-macos${MIN_MACOS}" \
        -o "$STAGE_DIR/${APP_NAME}-${arch}" \
        Sources/main.swift -framework AppKit -framework WebKit
}

package_bundle() {
    local binary_path="$1"
    local app_bundle="$2"

    echo "==> 组装 $(basename "$app_bundle")..."
    rm -rf "$app_bundle"
    mkdir -p "$app_bundle/Contents/MacOS" "$app_bundle/Contents/Resources"
    cp "$binary_path" "$app_bundle/Contents/MacOS/$APP_NAME"
    chmod +x "$app_bundle/Contents/MacOS/$APP_NAME"
    cp Info.plist "$app_bundle/Contents/Info.plist"
    cp Resources/AppIcon.icns "$app_bundle/Contents/Resources/AppIcon.icns"

    if [ -x "$HOME/.config/codesigning/sign-local.sh" ]; then
        echo "==> 固定本地证书签名 $(basename "$app_bundle")..."
        "$HOME/.config/codesigning/sign-local.sh" "$app_bundle"
    else
        echo "==> ad-hoc 签名 $(basename "$app_bundle")..."
        codesign --force --deep --sign - "$app_bundle"
    fi
    echo "==> 完成：$app_bundle"
}

package_zip() {
    local app_bundle="$1"
    local zip_path="${app_bundle}.zip"
    echo "==> 使用 ditto 打包分发压缩包 $(basename "$zip_path")..."
    rm -f "$zip_path"
    ditto -c -k --sequesterRsrc --keepParent "$app_bundle" "$zip_path"
    echo "==> 完成：$zip_path"
}

case "$MODE" in
    arm64)
        build_arch arm64
        package_bundle "$STAGE_DIR/${APP_NAME}-arm64" "$BUILD_DIR/${APP_NAME}.app"
        ;;
    universal)
        build_arch arm64
        build_arch x86_64
        echo "==> 合并通用二进制 (arm64 + x86_64)..."
        lipo -create \
            "$STAGE_DIR/${APP_NAME}-arm64" \
            "$STAGE_DIR/${APP_NAME}-x86_64" \
            -output "$STAGE_DIR/${APP_NAME}-universal"
        package_bundle "$STAGE_DIR/${APP_NAME}-universal" "$BUILD_DIR/${APP_NAME}-Universal.app"
        package_zip "$BUILD_DIR/${APP_NAME}-Universal.app"
        ;;
    all)
        build_arch arm64
        build_arch x86_64
        package_bundle "$STAGE_DIR/${APP_NAME}-arm64" "$BUILD_DIR/${APP_NAME}.app"
        echo "==> 合并通用二进制 (arm64 + x86_64)..."
        lipo -create \
            "$STAGE_DIR/${APP_NAME}-arm64" \
            "$STAGE_DIR/${APP_NAME}-x86_64" \
            -output "$STAGE_DIR/${APP_NAME}-universal"
        package_bundle "$STAGE_DIR/${APP_NAME}-universal" "$BUILD_DIR/${APP_NAME}-Universal.app"
        package_zip "$BUILD_DIR/${APP_NAME}-Universal.app"
        ;;
    *)
        echo "用法: $0 [arm64|universal|all]" >&2
        exit 1
        ;;
esac
rm -rf "$STAGE_DIR"
