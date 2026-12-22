# css

Use this package when you style HTML views in Swift with typed CSS and want colors that switch with dark mode, grouped layout helpers, and a color and font theme you can swap.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/css", branch: "main")`
- `.product(name: "CSS", package: "css")`
- `.product(name: "CSS Theming", package: "css")`
- `.product(name: "CSS Theming Foundation Integration", package: "css")`

## Products

- `CSS` (library)
- `CSS Theming` (library)
- `CSS Theming Foundation Integration` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### CSS

- `CSS` (enum)
- `CSS.Color` (struct)
- `CSS.Color.Property` (typealias)
- `CSS.List` (enum)
- `CSS.List.Style` (enum)
- `W3C.CSS.Stylesheet.Builder` (enum)
- `W3C.CSS.Stylesheet.Formatter` (struct)

### CSS_Theming

- `CSS.Border` (struct)
- `CSS.Border.Side` (enum)
- `CSS.Font` (struct)
- `CSS.Font.Defaults` (struct)
- `CSS.Font.Size` (enum)
- `CSS.Theme` (struct)
- `CSS.Theme.Background` (struct)
- `CSS.Theme.Background.Muted` (struct)
- `CSS.Theme.Border` (struct)
- `CSS.Theme.Border.Muted` (struct)
- `CSS.Theme.Branding` (struct)
- `CSS.Theme.Branding.Subtle` (struct)
- `CSS.Theme.Off` (struct)
- `CSS.Theme.Stylesheet` (struct)
- `CSS.Theme.Text` (struct)
- `CSS.Theming` (struct)

### CSS_Theming_Foundation_Integration

- `CSS.Theme.Stylesheet.Foundation` (enum)
- `CSS.Theme.Stylesheet.Foundation.Error` (enum)
