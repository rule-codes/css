import Color
import Color_W3C_CSS
public import W3C_CSS
import W3C_CSS_Color
public import W3C_CSS_Values

extension CSS {
    @frozen public struct Color: Hashable {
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

extension CSS.Color {
    private typealias sRGB = IEC.`61966`.`2`.`1`.SRGB

    public static func midpoint(
        from color1: CSS.Color,
        to color2: CSS.Color
    ) -> CSS.Color? {
        func midpoint(
            _ c1: W3C.CSS.Color,
            _ c2: W3C.CSS.Color
        ) -> W3C.CSS.Color? {
            guard let srgb1 = sRGB(c1), let srgb2 = sRGB(c2) else { return nil }

            let midR = (srgb1.r255 + srgb2.r255) / 2
            let midG = (srgb1.g255 + srgb2.g255) / 2
            let midB = (srgb1.b255 + srgb2.b255) / 2

            return .rgb(red: midR, green: midG, blue: midB)
        }

        let lightMid = midpoint(color1.light, color2.light)
        let darkMid = midpoint(color1.dark, color2.dark)

        guard let light = lightMid, let dark = darkMid else { return nil }
        return CSS.Color(light: light, dark: dark)
    }

    public static func readable(on backgroundColor: CSS.Color) -> Self {
        guard let srgb = sRGB(backgroundColor.light) else {
            return .init(.hex("000000"))
        }

        let brightness =
            (Double(srgb.r255) * 299 + Double(srgb.g255) * 587 + Double(srgb.b255) * 114) / 255000
        let color: W3C.CSS.Color = brightness > 0.5 ? .hex("000000") : .hex("FFFFFF")
        return .init(color)
    }
}

extension CSS.Color: CustomStringConvertible {
    public var description: String { value.description }
}
