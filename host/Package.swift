// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "DiskwatchFaber",
    platforms: [.macOS(.v15)],
    dependencies: [
        .package(path: "Packages/FaberRuntime")
    ],
    targets: [
        .executableTarget(
            name: "DiskwatchFaber",
            dependencies: [
                .product(name: "FaberRuntime", package: "FaberRuntime")
            ],
            path: "Sources/DiskwatchApp",
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
