public import W3C_CSS

public typealias ColorProperty = WithGlobal<DarkModeColor>

extension ColorProperty {

    @inlinable
    public static func single(_ color: W3C_CSS_Values::Color) -> ColorProperty {
        .value(DarkModeColor(color))
    }

    @inlinable
    public static func adaptive(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> ColorProperty {
        .value(DarkModeColor(light: light, dark: dark))
    }

    @inlinable
    public static func autoAdaptive(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color? = nil
    ) -> ColorProperty {
        .value(DarkModeColor(light: light, dark: dark))
    }
}

@usableFromInline
protocol ColorPropertyConvertible {

    static var injection: @Sendable (Self) -> ColorProperty { get }
}

extension DarkModeColor: ColorPropertyConvertible {
    @usableFromInline
    static let injection: @Sendable (DarkModeColor) -> ColorProperty = { .value($0) }
}

extension W3C_CSS_Values::Color: ColorPropertyConvertible {
    @usableFromInline
    static let injection: @Sendable (W3C_CSS_Values::Color) -> ColorProperty = { .single($0) }
}

extension W3C_CSS::Global: ColorPropertyConvertible {
    @usableFromInline
    static let injection: @Sendable (W3C_CSS::Global) -> ColorProperty = { .global($0) }
}
