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
        .library(name: "CSS HTML Render", targets: ["CSS HTML Render"]),
        .library(name: "CSS Layout", targets: ["CSS Layout"]),
        .library(name: "CSS Theming", targets: ["CSS Theming"]),
        .library(
            name: "CSS Theming Foundation Integration",
            targets: ["CSS Theming Foundation Integration"]
        ),
    ],
    traits: [
        .trait(
            name: "Layout",
            description: "CSS Layout: rows, columns and grids of HTML views"
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/axis", branch: "main"),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main"),
        .package(url: "https://github.com/rule-codes/layout", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
        .package(url: "https://github.com/rule-codes/html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/color", branch: "main", traits: ["W3cCss"]),
        .package(url: "https://github.com/rule-codes/iec-61966", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
    ],
    targets: [
        .target(
            name: "CSS HTML Render",
            dependencies: [
                .product(name: "HTML Render", package: "html-render"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Alignment", package: "w3c-css"),
                .product(name: "W3C CSS Animations", package: "w3c-css"),
                .product(name: "W3C CSS Backgrounds", package: "w3c-css"),
                .product(name: "W3C CSS Box Model", package: "w3c-css"),
                .product(name: "W3C CSS Cascade", package: "w3c-css"),
                .product(name: "W3C CSS Color", package: "w3c-css"),
                .product(name: "W3C CSS Compositing", package: "w3c-css"),
                .product(name: "W3C CSS Containment", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Filters", package: "w3c-css"),
                .product(name: "W3C CSS Flexbox", package: "w3c-css"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Grid", package: "w3c-css"),
                .product(name: "W3C CSS Images", package: "w3c-css"),
                .product(name: "W3C CSS Lists", package: "w3c-css"),
                .product(name: "W3C CSS Logical", package: "w3c-css"),
                .product(name: "W3C CSS Masking", package: "w3c-css"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "W3C CSS Multicolumn", package: "w3c-css"),
                .product(name: "W3C CSS Paged", package: "w3c-css"),
                .product(name: "W3C CSS Positioning", package: "w3c-css"),
                .product(name: "W3C CSS Scroll", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Text Decoration", package: "w3c-css"),
                .product(name: "W3C CSS Transforms", package: "w3c-css"),
                .product(name: "W3C CSS Transitions", package: "w3c-css"),
                .product(name: "W3C CSS UI", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "W3C CSS Variables", package: "w3c-css"),
                .product(name: "W3C CSS Visual", package: "w3c-css"),
                .product(name: "W3C CSS Writing Modes", package: "w3c-css"),
            ]
        ),
        .target(
            name: "CSS Layout",
            dependencies: [
                .target(name: "CSS"),
                .target(name: "CSS HTML Render"),
                .product(name: "Axis", package: "axis", condition: .when(traits: ["Layout"])),
                .product(name: "Geometry", package: "geometry", condition: .when(traits: ["Layout"])),
                .product(name: "HTML Render", package: "html-render", condition: .when(traits: ["Layout"])),
                .product(name: "Layout", package: "layout", condition: .when(traits: ["Layout"])),
                .product(name: "W3C CSS", package: "w3c-css", condition: .when(traits: ["Layout"])),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["Layout"])),
            ]
        ),
        .target(
            name: "CSS",
            dependencies: [
                .target(name: "CSS HTML Render"),
                .product(name: "HTML Render", package: "html-render"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "Color W3C CSS", package: "color"),
                .product(name: "IEC 61966", package: "iec-61966"),
                .product(name: "W3C CSS Alignment", package: "w3c-css"),
                .product(name: "W3C CSS Color", package: "w3c-css"),
                .product(name: "W3C CSS Box Model", package: "w3c-css"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "W3C CSS Animations", package: "w3c-css"),
                .product(name: "W3C CSS Cascade", package: "w3c-css"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Selectors", package: "w3c-css"),
                .product(name: "W3C CSS Syntax", package: "w3c-css"),
                .product(name: "W3C CSS Lists", package: "w3c-css"),
                .product(name: "W3C CSS Containment", package: "w3c-css"),
                .product(name: "W3C CSS Transitions", package: "w3c-css"),
                .product(name: "W3C CSS Backgrounds", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Flexbox", package: "w3c-css"),
                .product(name: "W3C CSS Grid", package: "w3c-css"),
                .product(name: "W3C CSS Images", package: "w3c-css"),
                .product(name: "W3C CSS Logical", package: "w3c-css"),
                .product(name: "W3C CSS Multicolumn", package: "w3c-css"),
                .product(name: "W3C CSS Positioning", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Text Decoration", package: "w3c-css"),
                .product(name: "W3C CSS UI", package: "w3c-css"),
                .product(name: "W3C CSS Compositing", package: "w3c-css"),
                .product(name: "W3C CSS Counter Styles", package: "w3c-css"),
                .product(name: "W3C CSS Easing", package: "w3c-css"),
                .product(name: "W3C CSS Filters", package: "w3c-css"),
                .product(name: "W3C CSS Masking", package: "w3c-css"),
                .product(name: "W3C CSS Paged", package: "w3c-css"),
                .product(name: "W3C CSS Pseudo Classes", package: "w3c-css"),
                .product(name: "W3C CSS Pseudo Elements", package: "w3c-css"),
                .product(name: "W3C CSS Scroll", package: "w3c-css"),
                .product(name: "W3C CSS Transforms", package: "w3c-css"),
                .product(name: "W3C CSS Variables", package: "w3c-css"),
                .product(name: "W3C CSS Visual", package: "w3c-css"),
                .product(name: "W3C CSS Writing Modes", package: "w3c-css"),
            ]
        ),
        .target(
            name: "CSS Theming",
            dependencies: [
                .target(name: "CSS"),
                .target(name: "CSS HTML Render"),
                .product(name: "HTML Render", package: "html-render"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Backgrounds", package: "w3c-css"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "W3C CSS Color", package: "w3c-css"),
                .product(name: "W3C CSS Selectors", package: "w3c-css"),
                .product(name: "W3C CSS Syntax", package: "w3c-css"),
                .product(name: "W3C CSS Variables", package: "w3c-css"),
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
                .target(name: "CSS Theming"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
            ]
        ),
        .testTarget(
            name: "CSS Tests",
            dependencies: [
                .target(name: "CSS"),
                .target(name: "CSS Theming"),
                .target(name: "CSS Theming Foundation Integration"),
                .product(name: "HTML Render Test Support", package: "html-render"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "W3C CSS Positioning", package: "w3c-css"),
                .product(name: "W3C CSS Selectors", package: "w3c-css"),
                .product(name: "W3C CSS Syntax", package: "w3c-css"),
                .product(name: "W3C CSS Animations", package: "w3c-css"),
                .product(name: "W3C CSS Cascade", package: "w3c-css"),
                .product(name: "W3C CSS Color", package: "w3c-css"),
                .product(name: "W3C CSS Containment", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "W3C CSS Transforms", package: "w3c-css"),
                .product(name: "W3C CSS Transitions", package: "w3c-css"),
                .product(name: "W3C CSS Pseudo Classes", package: "w3c-css"),
            ],
            path: "Tests/CSS Tests"
        ),
        .testTarget(
            name: "CSS HTML Render Tests",
            dependencies: [
                .target(name: "CSS HTML Render"),
                .product(name: "HTML Render Test Support", package: "html-render"),
                .product(name: "W3C CSS Backgrounds", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "W3C CSS Color", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Filters", package: "w3c-css"),
                .product(name: "W3C CSS Flexbox", package: "w3c-css"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Text Decoration", package: "w3c-css"),
                .product(name: "W3C CSS Transforms", package: "w3c-css"),
                .product(name: "W3C CSS Transitions", package: "w3c-css"),
                .product(name: "W3C CSS UI", package: "w3c-css"),
                .product(name: "W3C CSS Variables", package: "w3c-css"),
                .product(name: "W3C CSS Alignment", package: "w3c-css"),
                .product(name: "W3C CSS Positioning", package: "w3c-css"),
            ]
        ),
        .testTarget(
            name: "CSS Layout Tests",
            dependencies: [
                .target(name: "CSS"),
                .target(name: "CSS Layout"),
                .target(name: "CSS HTML Render"),
                .product(name: "HTML Render", package: "html-render", condition: .when(traits: ["Layout"])),
                .product(name: "Layout", package: "layout", condition: .when(traits: ["Layout"])),
                .product(name: "W3C CSS", package: "w3c-css", condition: .when(traits: ["Layout"])),
            ]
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
