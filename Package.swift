// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "OverlayX",
    platforms: [
        .macOS(.v11)
    ],
    products: [
        .executable(
            name: "OverlayX",
            targets: ["OverlayX"]
        )
    ],
    targets: [
        .executableTarget(
            name: "OverlayX",
            path: "Sources",
            resources: [
                .process("Info.plist")
            ]
        )
    ]
)
