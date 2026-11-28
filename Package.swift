// swift-tools-version:6.4

import PackageDescription

let package = Package(
    name: "swift-AOC",
    dependencies: [
        .package(url: "https://github.com/apple/swift-collections", exact: "1.7.6")
    ],
    targets: [
        // MARK: Utilities
        .target(
            name: "Utilities"
        ),

        // MARK: 2026
        .executableTarget(
            name: "AOC2026",
            dependencies: [
                "Utilities"
            ],
            path: "Sources/2026"
        ),
        .testTarget(
            name: "2026Tests",
            dependencies: ["AOC2026"]
        )
    ]
)
