public import W3C_CSS
public import W3C_CSS_Values

extension CSS.Color.Property {

    @inlinable
    public static func single(_ color: W3C.CSS.Color) -> CSS.Color.Property {
        .value(CSS.Color(color))
    }

    @inlinable
    public static func adaptive(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> CSS.Color.Property {
        .value(CSS.Color(light: light, dark: dark))
    }

    @inlinable
    public static func autoAdaptive(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color? = nil
    ) -> CSS.Color.Property {
        .value(CSS.Color(light: light, dark: dark))
    }
}
