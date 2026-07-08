// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "UnityCrashSight",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "UnityCrashSight",
            targets: ["UnityCrashSightWrapper"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.0"),
    ],
    targets: [
        // ========== Wrapper Target（统一管理系统依赖）==========
        .target(
            name: "UnityCrashSightWrapper",
            dependencies: [
                .byName(name: "CrashSight"),
                .byName(name: "UnityCrashSight"),
                .product(name: "UnityBridge", package: "UnityBridge"),
            ],
            path: "UnityCrashSightWrapper",
            linkerSettings: [
                // iOS 系统框架
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("MetricKit"),
                .linkedFramework("OSLog"),
                .linkedFramework("CFNetwork"),
                
                // 系统库
            ]
        ),
        
        // ========== Binary Frameworks ==========
        .binaryTarget(
            name: "CrashSight",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/2.0.2-dev-1481115/CrashSight.xcframework.zip",
            checksum: "1a65ab4abc9271b4d8678825833642247be2886b5351f383187a74fe097c51b1"
        ),
        .binaryTarget(
            name: "UnityCrashSight",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/2.0.2-dev-1481115/UnityCrashSight.xcframework.zip",
            checksum: "675ff385d20031674a88db0bf9e79498028a546721a10062b88594fa7ac5164f"
        )
    ]
)
