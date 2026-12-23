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
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main", traits: ["Byte"]),
        .package(url: "https://github.com/rule-codes/w3c-svg", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-18004", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Number", "Conversions", "Tagged"]),
        .package(url: "https://github.com/rule-codes/space", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/dictionary", branch: "main"),
        .package(url: "https://github.com/rule-codes/hash-table", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer", branch: "main", traits: ["Linear", "Ring", "Sharing"]),
        .package(url: "https://github.com/rule-codes/memory", branch: "main"),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
    ],
    targets: [
        .target(
            name: "SVG",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Renderer", package: "renderer"),
                .product(name: "Renderer Document", package: "renderer"),
                .product(name: "W3C SVG", package: "w3c-svg"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Formatter", package: "formatter"),
                .product(name: "Space", package: "space"),
                .product(name: "Dictionary", package: "dictionary"),
                .product(name: "Dictionary Ordered", package: "dictionary"),
                .product(name: "Buffer Sharing", package: "buffer"),
                .product(name: "Hash Table Indexed", package: "hash-table"),
                .product(name: "Hash Table", package: "hash-table"),
                .product(name: "Buffer Linear", package: "buffer"),
                .product(name: "Buffer", package: "buffer"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Storage", package: "storage"),
            ]
        ),
        .target(
            name: "SVG ISO 18004",
            dependencies: [
                .target(name: "SVG"),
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
                .product(name: "W3C SVG", package: "w3c-svg"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "Space", package: "space"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Renderer", package: "renderer"),
                .product(name: "Renderer Document", package: "renderer"),
                .product(name: "Dictionary Ordered", package: "dictionary"),
            ],
            path: "Tests/SVG Tests"
        ),
        .testTarget(
            name: "SVG ISO 18004 Tests",
            dependencies: [
                .target(name: "SVG ISO 18004"),
                .product(
                    name: "ISO 18004",
                    package: "iso-18004",
                    condition: .when(traits: ["ISO_18004"])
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
