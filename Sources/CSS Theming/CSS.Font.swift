public import CSS
import CSS_HTML_Render
import HTML_Render
import W3C_CSS
public import W3C_CSS_Fonts
public import W3C_CSS_Text

extension CSS {
    @frozen public struct Font: Hashable, Sendable {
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

extension WHATWG.HTML.CSS {
    @discardableResult
    @inlinable
    public func font(
        _ font: CSS.Font
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<
                    WHATWG.HTML.Styled<
                        WHATWG.HTML.Styled<
                            WHATWG.HTML.Styled<
                                WHATWG.HTML.Styled<
                                    WHATWG.HTML.Styled<Base, W3C.CSS.FontFamily>,
                                    W3C.CSS.FontSize
                                >,
                                W3C.CSS.FontStretch
                            >,
                            W3C.CSS.FontStyle
                        >,
                        W3C.CSS.FontVariant
                    >,
                    W3C.CSS.FontWeight
                >,
                W3C.CSS.LineHeight
            >
        >
    {
        self
            .fontFamily(font.family)
            .fontSize(font.size)
            .fontStretch(font.stretch)
            .fontStyle(font.style)
            .fontVariant(font.variant)
            .fontWeight(font.weight)
            .lineHeight(font.lineHeight)
    }
}
