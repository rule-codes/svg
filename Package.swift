// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "svg",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "SVG", targets: ["SVG"]),
        .library(name: "SVG ISO 18004", targets: ["SVG ISO 18004"]),
    ],
    traits: [
        .trait(
            name: "ISO_18004",
            description: "SVG ISO 18004: a QR code symbol from swift-iso-18004, drawn as SVG"
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/svg-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-svg", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-18004", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
        .package(url: "https://github.com/rule-codes/test", branch: "main"),
        .package(url: "https://github.com/rule-codes/test-runner", branch: "main", traits: ["SwiftSyntax"]),
        .package(
            url: "https://github.com/rule-codes/space",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "SVG",
            dependencies: [
                .product(name: "SVG Render", package: "svg-render"),
                .product(name: "W3C SVG", package: "w3c-svg"),
            ]
        ),
        .target(
            name: "SVG ISO 18004",
            dependencies: [
                .target(name: "SVG"),
                .product(name: "SVG Render", package: "svg-render", condition: .when(traits: ["ISO_18004"])),
                .product(
                    name: "ISO 18004",
                    package: "iso-18004",
                    condition: .when(traits: ["ISO_18004"])
                ),
            ]
        ),
        .testTarget(
            name: "SVG Tests",
            dependencies: [
                .target(name: "SVG"),
                .product(name: "SVG Render", package: "svg-render"),
                .product(name: "W3C SVG", package: "w3c-svg"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "Space", package: "space"),
                .product(name: "Test", package: "test"),
                .product(name: "Test Runner Inline Snapshot", package: "test-runner"),
            ],
            path: "Tests/SVG Tests"
        ),
        .testTarget(
            name: "SVG ISO 18004 Tests",
            dependencies: [
                .target(name: "SVG ISO 18004"),
                .product(
                    name: "ISO 18004",
                    package: "iso-18004"
                ),
            ],
            path: "Tests/SVG ISO 18004 Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
