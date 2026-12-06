public import W3C_CSS
public import W3C_CSS_Values

extension CSS {
    public struct Color: Sendable, Hashable {
        public let light: W3C.CSS.Color

        public let dark: W3C.CSS.Color

        @inlinable
        public init(
            light: W3C.CSS.Color,
            dark: W3C.CSS.Color? = nil
        ) {
            self.light = light
            self.dark = dark ?? light.darker()
        }

        @inlinable
        public init(_ color: W3C.CSS.Color) {
            self.light = color
            self.dark = color
        }
    }
}

extension CSS.Color {
    public typealias Property = W3C.CSS.WithGlobal<CSS.Color>
}

extension CSS.Color {

    public static func color(_ color: W3C.CSS.Color) -> CSS.Color {
        .init(light: color, dark: color)
    }
}

extension CSS.Color {

    @inlinable
    public var isSingleColor: Bool { light == dark }

    /// The colour as one CSS value: `light-dark(light, dark)` (CSS Color Level 5, section 13), or the
    /// light colour where the two are the same. Which one a browser uses follows the element's
    /// `color-scheme`; the theme stylesheet sets it on the root, and `data-theme` chooses one.
    @inlinable
    public var value: W3C.CSS.Color {
        isSingleColor ? light : .lightDark(light, dark)
    }
}

extension CSS.Color {

    @inlinable
    public func map(
        _ transform: (W3C.CSS.Color) -> W3C.CSS.Color
    ) -> CSS.Color {
        CSS.Color(
            light: transform(light),
            dark: transform(dark)
        )
    }

    @inlinable
    public func flatMap(_ transform: (W3C.CSS.Color) -> CSS.Color) -> CSS.Color {
        let lightTransformed = transform(light)
        let darkTransformed = transform(dark)
        return CSS.Color(
            light: lightTransformed.light,
            dark: darkTransformed.dark
        )
    }
}

extension CSS.Color {

    @inlinable
    public func adjustBrightness(by percentage: Double) -> CSS.Color {
        map { $0.adjustBrightness(by: percentage) }
    }

    @inlinable
    public func darker(by percentage: Double = 0.2) -> CSS.Color {
        map { $0.darker(by: percentage) }
    }

    @inlinable
    public func lighter(by percentage: Double = 0.2) -> CSS.Color {
        map { $0.lighter(by: percentage) }
    }

    @inlinable
    public func opacity(_ alpha: Double) -> CSS.Color {
        map { $0.opacity(alpha) }
    }
}

extension CSS.Color {

    @inlinable
    public func withDarkColor(_ dark: W3C.CSS.Color) -> CSS.Color {
        CSS.Color(light: self.light, dark: dark)
    }
}

extension W3C.CSS.Color {

    @inlinable
    public func withDarkColor(_ dark: W3C.CSS.Color) -> CSS.Color {
        CSS.Color(light: self, dark: dark)
    }
}

extension CSS.Color: CustomStringConvertible {
    /// The colour as CSS writes it: see `value`.
    public var description: String { value.description }
}
