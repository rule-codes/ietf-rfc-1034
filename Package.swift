// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-1034",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 1034", targets: ["IETF RFC 1034"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-1035", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 1034",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "RFC 1035", package: "ietf-rfc-1035"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 1034 Tests",
            dependencies: [
                .target(name: "IETF RFC 1034")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableExperimentalFeature("SuppressedAssociatedTypes"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
