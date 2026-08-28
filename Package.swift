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
            url: "https://downloads.ipqualityscore.com/swift/fraudengine/2.7.1/IPQualityScore.xcframework.zip",
            checksum: "ede4fcbf4ece9e63ad2da59b4a58bf2ccc6134a4eadbb9e2eafc8fdc2d62de0f"
        )
    ]
)
