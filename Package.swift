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
        .package(url: "https://github.com/rule-codes/color", branch: "main", traits: ["W3cCss"]),
        .package(url: "https://github.com/rule-codes/iec-61966", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
    ],
    targets: [
        .target(
            name: "CSS",
            dependencies: [
                .product(name: "CSS HTML Rendering", package: "css-html-render"),
                .product(name: "CSS HTML Layout Render", package: "css-html-layout-render"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "HTML Rendering Core", package: "html-render"),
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
            name: "CSS SwiftUI",
            dependencies: [
                .target(name: "CSS Theming")
            ]
        ),
        .testTarget(
            name: "CSS Tests",
            dependencies: [
                .target(name: "CSS"),
                .target(name: "CSS Theming"),
                .target(name: "CSS Theming Foundation Integration"),
                .product(name: "HTML Rendering Core Test Support", package: "html-render"),
            ],
            path: "Tests/CSS Tests"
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
