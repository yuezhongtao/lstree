#!/bin/bash

set -e

APP_NAME="LSTree"
BUILD_DIR=".build/release"
DMG_DIR=".build/dmg"
OUTPUT_DMG="${APP_NAME}.dmg"

echo "🔨 Building release..."
swift build -c release

echo "📦 Creating app bundle..."
mkdir -p "${DMG_DIR}/${APP_NAME}.app/Contents/MacOS"
mkdir -p "${DMG_DIR}/${APP_NAME}.app/Contents/Resources"

# 复制可执行文件
cp "${BUILD_DIR}/${APP_NAME}" "${DMG_DIR}/${APP_NAME}.app/Contents/MacOS/"

# 创建 Info.plist
cat > "${DMG_DIR}/${APP_NAME}.app/Contents/Info.plist" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>${APP_NAME}</string>
    <key>CFBundleIdentifier</key>
    <string>com.yourcompany.${APP_NAME}</string>
    <key>CFBundleName</key>
    <string>${APP_NAME}</string>
    <key>CFBundleVersion</key>
    <string>1.0.0</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0.0</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>LSMinimumSystemVersion</key>
    <string>14.0</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
</dict>
</plist>
EOF

echo "💿 Creating DMG..."
rm -f "${OUTPUT_DMG}"
hdiutil create -volname "${APP_NAME}" \
    -srcfolder "${DMG_DIR}" \
    -ov -format UDZO \
    "${OUTPUT_DMG}"

echo "🧹 Cleaning up..."
rm -rf "${DMG_DIR}"

echo "✅ Done! Output: ${OUTPUT_DMG}"


