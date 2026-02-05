// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "LSTree",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "LSTree", targets: ["LSTree"])
    ],
    targets: [
        .executableTarget(
            name: "LSTree",
            path: "Sources/LSTree",
            swiftSettings: [
                .enableExperimentalFeature("StrictConcurrency")
            ]
        )
    ]
)
