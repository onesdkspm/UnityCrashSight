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
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.3"),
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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/2.0.3-dev-1481416/CrashSight.xcframework.zip",
            checksum: "4df49ab1009fe22094ffd08518e34cab61e9d744d7fb620df0a656227a98b7f1"
        ),
        .binaryTarget(
            name: "UnityCrashSight",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/2.0.3-dev-1481416/UnityCrashSight.xcframework.zip",
            checksum: "fa19cd7972d80aaaa78f55dcec000a8129559f2d645d11604a4deeccd630d70f"
        )
    ]
)
