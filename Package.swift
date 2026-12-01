// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorMockLocationDetector",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorMockLocationDetector",
            targets: ["MockLocationDetectorPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "MockLocationDetectorPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/MockLocationDetectorPlugin"),
        .testTarget(
            name: "MockLocationDetectorPluginTests",
            dependencies: ["MockLocationDetectorPlugin"],
            path: "ios/Tests/MockLocationDetectorPluginTests")
    ]
)
