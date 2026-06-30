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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/4.3.3.138-dev-1474873/CrashSight.xcframework.zip",
            checksum: "3a44fa6ab91ce225d4de652a11ca8dfb62ab7898bb457712f67d5dfcb713a35a"
        ),
        .binaryTarget(
            name: "UnityCrashSight",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityCrashSight/4.3.3.138-dev-1474873/UnityCrashSight.xcframework.zip",
            checksum: "6ccfe6bb0bb82d8c19d40c25e3689901f63f4acf86f52eb63e6fe1b822343504"
        )
    ]
)
