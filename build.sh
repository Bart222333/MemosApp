#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

MODE="${1:-all}" # arm64 | universal | all
APP_NAME="Memos"
BUILD_DIR="$SCRIPT_DIR/build"
STAGE_DIR="$BUILD_DIR/stage"
MIN_MACOS="13.0"
SIGN_SCRIPT="$HOME/.config/codesigning/sign-local.sh"

if [ ! -x "$SIGN_SCRIPT" ]; then
    echo "错误: 找不到本地固定签名脚本 $SIGN_SCRIPT" >&2
    exit 1
fi

mkdir -p "$BUILD_DIR" "$STAGE_DIR"
rm -rf "$BUILD_DIR/${APP_NAME}-Universal.app" "$STAGE_DIR/universal"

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

    echo "==> 固定本地证书签名 $(basename "$app_bundle")..."
    "$SIGN_SCRIPT" "$app_bundle"
    echo "==> 完成：$app_bundle"
}

package_zip() {
    local app_bundle="$1"
    local zip_path="$2"
    echo "==> 使用 ditto 打包分发压缩包 $(basename "$zip_path")..."
    rm -f "$zip_path"
    ditto -c -k --sequesterRsrc --keepParent "$app_bundle" "$zip_path"
    echo "==> 完成：$zip_path"
}

package_universal_zip() {
    echo "==> 合并通用二进制 (arm64 + x86_64)..."
    lipo -create \
        "$STAGE_DIR/${APP_NAME}-arm64" \
        "$STAGE_DIR/${APP_NAME}-x86_64" \
        -output "$STAGE_DIR/${APP_NAME}-universal"
    mkdir -p "$STAGE_DIR/universal"
    package_bundle "$STAGE_DIR/${APP_NAME}-universal" "$STAGE_DIR/universal/${APP_NAME}.app"
    package_zip "$STAGE_DIR/universal/${APP_NAME}.app" "$BUILD_DIR/${APP_NAME}-Universal.app.zip"
    rm -rf "$STAGE_DIR/universal"
}

case "$MODE" in
    arm64)
        build_arch arm64
        package_bundle "$STAGE_DIR/${APP_NAME}-arm64" "$BUILD_DIR/${APP_NAME}.app"
        package_zip "$BUILD_DIR/${APP_NAME}.app" "$BUILD_DIR/${APP_NAME}-arm64.app.zip"
        ;;
    universal)
        build_arch arm64
        build_arch x86_64
        package_universal_zip
        ;;
    all)
        build_arch arm64
        build_arch x86_64
        package_bundle "$STAGE_DIR/${APP_NAME}-arm64" "$BUILD_DIR/${APP_NAME}.app"
        package_zip "$BUILD_DIR/${APP_NAME}.app" "$BUILD_DIR/${APP_NAME}-arm64.app.zip"
        package_universal_zip
        ;;
    *)
        echo "用法: $0 [arm64|universal|all]" >&2
        exit 1
        ;;
esac
rm -rf "$STAGE_DIR"
