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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/2.0.2/CrashSight.xcframework.zip",
            checksum: "38de7ed2cb4387016f257da509c7f72fbf426f4ea92a83cecbde0ca3ea8b3b00"
        ),
        .binaryTarget(
            name: "UnityCrashSight",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/2.0.2/UnityCrashSight.xcframework.zip",
            checksum: "c5a21fddf08e92c00e89696dfef5c9b2dfbdecbef230317cb427dc34262f55b8"
        )
    ]
)
