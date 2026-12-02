// swift-tools-version:5.6
import PackageDescription

// Version checklist matching the Xcode remote SPM products on iOSDemo.
// The app target links those products directly (not this local package),
// so binary frameworks embed reliably.
let package = Package(
    name: "TakuSDKDeps",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "TakuSDKDeps", targets: ["TakuSDKDeps"]),
    ],
    dependencies: [
        .package(url: "https://github.com/taku-packages/AnyThinkiOS_SPM.git", exact: "6.5.94"),
        .package(url: "https://github.com/taku-packages/AnyThinkMediationAdxSmartdigimktCNAdapter_SPM.git", exact: "60591.2.10"),
        .package(url: "https://github.com/kuying-ads/kuyingSDK_Spm.git", exact: "6.5.91"),
        .package(url: "https://github.com/taku-packages/AnyThinkMediationConfigAdapter_SPM.git", exact: "10.0.0"),
        .package(url: "https://github.com/taku-packages/AnyThinkDebugUISDK_SPM.git", exact: "1.1.1"),
    ],
    targets: [
        .target(
            name: "TakuSDKDeps",
            dependencies: [
                .product(name: "AnyThinkiOS", package: "AnyThinkiOS_SPM"),
                .product(name: "AnyThinkMediationAdxSmartdigimktCNAdapter", package: "AnyThinkMediationAdxSmartdigimktCNAdapter_SPM"),
                .product(name: "SmartdigimktCNSDK", package: "kuyingSDK_Spm"),
                .product(name: "AnyThinkMediationConfigAdapter", package: "AnyThinkMediationConfigAdapter_SPM"),
                .product(name: "AnyThinkDebugUISDK", package: "AnyThinkDebugUISDK_SPM"),
            ],
            path: "Sources/TakuSDKDeps"
        )
    ]
)
