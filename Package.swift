// swift-tools-version: 6.4

import PackageDescription

let swiftSettings = [SwiftSetting.enableUpcomingFeature("ApproachableConcurrency")]
let easyMock = Target.Dependency.product(name: "EasyMock", package: "easy-mock-swift-package")
let package = Package(
    name: "EasyAnalytics",
    platforms: [
        .iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v10), .visionOS(.v1)
    ],
    products: [
        .library(name: "EasyAnalytics", targets: ["EasyAnalytics"]),
        .library(name: "EasyPostHogAnalytics", targets: ["EasyPostHogAnalytics"])
    ],
    dependencies: [
        .package(url: "https://github.com/PaoloProdossimoLopes/easy-mock-swift-package.git", from: "0.2.0"),
        .package(url: "https://github.com/PostHog/posthog-ios.git", from: "4.5.10", traits: [])
    ],
    targets: [
        .target(name: "EasyAnalytics", swiftSettings: swiftSettings),

        .target(
            name: "EasyPostHogAnalytics",
            dependencies: [
                "EasyAnalytics",
                .product(name: "PostHog", package: "posthog-ios")
            ],
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "EasyPostHogAnalyticsTests",
            dependencies: ["EasyPostHogAnalytics", easyMock],
            swiftSettings: swiftSettings
        )
    ]
)
