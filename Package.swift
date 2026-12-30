// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "AnyThinkMediationTTAdapter_Mix",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "AnyThinkMediationTTAdapter_Mix",
            targets: ["AnyThinkMediationTTAdapter_MixTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/taku-packages/AnyThinkiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "8.0.2")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkTTAdapter_Mix",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/AnyThink_Release/iosnetwork_2/AnyThinkTTAdapter_Mix/8.0.2.2.0/AnyThinkTTAdapter_Mix-8.0.2.2.0.zip",
            checksum: "TODO_CHECKSUM"
        ),
        .target(
            name: "AnyThinkMediationTTAdapter_MixTarget",
            dependencies: [
                "AnyThinkTTAdapter_Mix",
                .product(name: "AnyThinkiOS", package: "AnyThinkiOS_SPM"),
                .product(name: "BUAdSDK", package: "Ads-CN"),
                .product(name: "CSJMediation", package: "Ads-CN")
            ],
            path: "Sources/AnyThinkMediationTTAdapter_MixTarget"
        )
    ]
)
