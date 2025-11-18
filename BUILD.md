# Building OverlayX

## Quick Start (Xcode)

1. Open Xcode
2. File → New → Project
3. Select "macOS" → "App"
4. Configure:
   - Product Name: `OverlayX`
   - Bundle Identifier: `com.saml1211.overlayx`
   - Interface: `AppKit`
   - Language: `Swift`
   - Organization Identifier: `com.saml1211`
5. Save in a different directory
6. Delete the default Swift files Xcode created
7. Add the files from this repository:
   - Drag `Sources/*.swift` into your Xcode project
   - Select "Copy items if needed"
8. Replace the Info.plist with the one from this repository
9. Build: ⌘B
10. Run: ⌘R

## Building from Command Line

If you have an existing `.xcodeproj` file:

```bash
xcodebuild clean build \
  -scheme OverlayX \
  -configuration Release \
  -derivedDataPath ./build
```

The built app will be in: `./build/Build/Products/Release/OverlayX.app`

## Manual Build with swiftc

For development/testing without Xcode project:

```bash
# Compile
swiftc -o OverlayX \
  -sdk /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk \
  -target x86_64-apple-macosx11.0 \
  -framework Cocoa \
  Sources/*.swift

# This creates a command-line executable, not a proper app bundle
# For a full app bundle, use Xcode
```

## Swift Package Manager

A Package.swift is provided for code organization and dependency management, but note that SPM doesn't fully support macOS app bundles with Info.plist integration. Use Xcode for building distributable applications.

```bash
swift build  # Compiles but doesn't create app bundle
```

## Requirements

- macOS 11.0+
- Xcode 13.0+ (for development)
- Swift 5.7+

## Troubleshooting

**"No such file or directory: OverlayX.xcodeproj"**
- This project doesn't include an .xcodeproj file
- Follow the Quick Start instructions above to create one

**Build fails with permission errors**
- Ensure Xcode has full disk access
- Check that all Swift files are added to the target

**App doesn't show menu bar icon**
- Verify Info.plist has `LSUIElement` set to `true`
- Check that the app is properly signed (for distribution)
