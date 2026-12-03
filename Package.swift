// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "css",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "CSS", targets: ["CSS"]),
        .library(name: "CSS Theming", targets: ["CSS Theming"]),
        .library(
            name: "CSS Theming Foundation Integration",
            targets: ["CSS Theming Foundation Integration"]
        ),
        .library(name: "CSS Test Support", targets: ["CSS Test Support"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/css-html-render",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/css-html-layout-render",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["Lock", "Map", "Shared", "Cursor"]),
        .package(url: "https://github.com/rule-codes/memory-allocation", branch: "main", traits: ["MemoryAllocatorArena", "MemoryInline", "MemorySmall"]),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main", traits: ["Coder", "Parser", "Serializer"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Carrier", "Map"]),
        .package(url: "https://github.com/rule-codes/ratio", branch: "main", traits: ["Bit", "Ordinal", "Difference"]),
        .package(url: "https://github.com/rule-codes/span", branch: "main", traits: ["Iterator", "Byte"]),
        .package(url: "https://github.com/rule-codes/finite", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/point", branch: "main", traits: ["Affine", "Tagged"]),
        .package(url: "https://github.com/rule-codes/displacement", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/affine", branch: "main", traits: ["Tagged", "Vector"]),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/collection", branch: "main", traits: ["Repetition", "Search"]),
        .package(url: "https://github.com/rule-codes/coordinate", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/cyclic", branch: "main", traits: ["Index", "Tagged"]),
        .package(url: "https://github.com/rule-codes/difference", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Conversions", "Number", "Radix", "Tagged"]),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main", traits: ["Repetition", "Search"]),
        .package(
            url: "https://github.com/rule-codes/parser",
            branch: "main",
            traits: ["Always", "Append", "Choice", "Either", "Iterator", "IteratorLeaves", "Map", "Optic", "Pair", "Predicate", "Product", "Repetition", "Skip"]
        ),
        .package(url: "https://github.com/rule-codes/predicate", branch: "main", traits: ["Always"]),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main"),
        .package(url: "https://github.com/rule-codes/serializer", branch: "main", traits: ["Always", "Byte", "Either", "Map", "Optic", "Pair", "Repetition"]),
        .package(url: "https://github.com/rule-codes/text", branch: "main", traits: ["Byte", "Casing"]),
        .package(url: "https://github.com/rule-codes/time", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/translation", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/color", branch: "main", traits: ["W3cCss"]),
        .package(url: "https://github.com/rule-codes/iec-61966", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
    ],
    targets: [
        .target(
            name: "CSS",
            dependencies: [
                .product(name: "CSS HTML Rendering", package: "css-html-render"),
                .product(name: "CSS HTML Layout Rendering", package: "css-html-layout-render"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "Color W3C CSS", package: "color"),
                .product(name: "IEC 61966", package: "iec-61966"),
            ]
        ),
        .target(
            name: "CSS Theming",
            dependencies: [
                .target(name: "CSS"),
                .product(name: "CSS HTML Rendering", package: "css-html-render"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "W3C CSS", package: "w3c-css"),
            ]
        ),
        .target(
            name: "CSS Theming Foundation Integration",
            dependencies: [
                .target(name: "CSS Theming")
            ]
        ),
        .target(
            name: "CSS Test Support",
            dependencies: [
                .target(name: "CSS"),
                .target(name: "CSS Theming"),
                .product(name: "HTML Rendering Core Test Support", package: "html-render"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "CSS Tests",
            dependencies: [
                .target(name: "CSS"),
                .target(name: "CSS Test Support"),
                .target(name: "CSS Theming"),
                .target(name: "CSS Theming Foundation Integration"),
            ],
            path: "Tests/CSS Tests"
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
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
