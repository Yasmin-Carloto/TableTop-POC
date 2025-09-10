// swift-tools-version:6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ImmersiveContent",
    platforms: [
        .visionOS(.v2),
        .macOS(.v15),
        .iOS(.v18)
    ],
    products: [
        .library(
            name: "ImmersiveContent",
            targets: ["ImmersiveContent"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "ImmersiveContent",
            dependencies: [])
    ]
)
