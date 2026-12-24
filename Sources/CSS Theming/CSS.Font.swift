public import CSS
import Product_Macro
import W3C_CSS
public import W3C_CSS_Fonts
public import W3C_CSS_Text

extension CSS {
    @Memberwise
    @frozen public struct Font: Hashable {
        public let family: W3C.CSS.FontFamily
        public let size: W3C.CSS.FontSize
        public let stretch: W3C.CSS.FontStretch
        public let style: W3C.CSS.FontStyle
        public let variant: W3C.CSS.FontVariant
        public let weight: W3C.CSS.FontWeight
        public let lineHeight: W3C.CSS.LineHeight
    }
}
