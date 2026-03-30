// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "UI",
    platforms: [
        .iOS(.v17),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "UI",
            targets: ["UI"]
        )
    ],
    targets: [
        .target(
            name: "UI",
            resources: [
                .process("Resources/Assets.xcassets")
            ]
        ),
        .testTarget(
            name: "UITests",
            dependencies: ["UI"]
        )
    ]
)
