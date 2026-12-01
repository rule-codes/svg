// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "testing",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    dependencies: [
        .package(path: ".."),
        .package(url: "https://github.com/rule-codes/svg-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/test", branch: "main"),
        .package(url: "https://github.com/rule-codes/tests", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/space",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "SVG Test Support",
            dependencies: [
                .product(name: "SVG", package: "svg"),
                .product(name: "SVG Rendering", package: "svg-render"),
                .product(name: "Test", package: "test"),
                .product(
                    name: "Space Test Support",
                    package: "space"
                ),
            ],
            path: "Support"
        ),
        .testTarget(
            name: "SVG Snapshot Tests",
            dependencies: [
                .target(name: "SVG Test Support"),
                .product(name: "Tests Inline Snapshot", package: "tests"),
            ],
            path: "SVG Snapshot Tests"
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

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem
}
