public import CSS
import W3C_CSS
public import W3C_CSS_Fonts
public import W3C_CSS_Text

extension CSS {
    @frozen public struct Font: Hashable {
        public let family: W3C.CSS.FontFamily
        public let size: W3C.CSS.FontSize
        public let stretch: W3C.CSS.FontStretch
        public let style: W3C.CSS.FontStyle
        public let variant: W3C.CSS.FontVariant
        public let weight: W3C.CSS.FontWeight
        public let lineHeight: W3C.CSS.LineHeight

        public init(
            family: W3C.CSS.FontFamily,
            size: W3C.CSS.FontSize,
            stretch: W3C.CSS.FontStretch,
            style: W3C.CSS.FontStyle,
            variant: W3C.CSS.FontVariant,
            weight: W3C.CSS.FontWeight,
            lineHeight: W3C.CSS.LineHeight
        ) {
            self.family = family
            self.size = size
            self.stretch = stretch
            self.style = style
            self.variant = variant
            self.weight = weight
            self.lineHeight = lineHeight
        }
    }
}
