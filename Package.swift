// swift-tools-version:6.1
import PackageDescription

let package = Package(
    name: "IPQualityScore",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "IPQualityScore",
            targets: ["IPQualityScore"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "IPQualityScore",
            url: "https://downloads.ipqualityscore.com/swift/fraudengine/2.7.0/IPQualityScore.xcframework.zip",
            checksum: "78d3eefdb65fead71492d2d45f22d7df030c81d6ed2f4c12be8385e40b27207e"
        )
    ]
)
