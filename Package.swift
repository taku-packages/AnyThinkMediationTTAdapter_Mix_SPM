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
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/AnyThink_Release/iosnetwork_2/AnyThinkTTAdapter_Mix/80002.2.0/AnyThinkTTAdapter_Mix-80002.2.0.zip",
            checksum: "a6ed599d48dbd7397d6842b31be675a14a4e1328761446e4ba89bbaa8a6ab02e"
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
