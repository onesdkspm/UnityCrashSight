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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/2.0.3/CrashSight.xcframework.zip",
            checksum: "53f9fd2f17b5f03e248bdadf0f2153a870633ef33f78ebe84065a4bb6a9580f7"
        ),
        .binaryTarget(
            name: "UnityCrashSight",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/2.0.3/UnityCrashSight.xcframework.zip",
            checksum: "a822046b8151b6c2ed451537c77478474baa1023cbce6b7a2321f6fab69bba0e"
        )
    ]
)
