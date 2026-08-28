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
            url: "https://downloads.ipqualityscore.com/swift/fraudengine/2.8.0/IPQualityScore.xcframework.zip",
            checksum: "1c74e26f8be85e150e16318609f105397623337505b93d0105e02c39cf0ee0ae"
        )
    ]
)
