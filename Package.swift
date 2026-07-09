// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "OriaDesignSystem",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "OriaDesignSystem",
            targets: ["OriaDesignSystem"]
        )
    ],
    targets: [
        .target(
            name: "OriaDesignSystem",
            resources: [
                .process("Resources/Fonts"),
                .process("Resources/Media.xcassets")
            ]
        )
    ]
)
