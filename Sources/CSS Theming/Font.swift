public import CSS
public import W3C_CSS
import HTML_Rendering

public struct Font: Hashable, Sendable {
    public let family: W3C_CSS::FontFamily
    public let size: W3C_CSS::FontSize
    public let stretch: W3C_CSS::FontStretch
    public let style: W3C_CSS::FontStyle
    public let variant: W3C_CSS::FontVariant
    public let weight: W3C_CSS::FontWeight
    public let lineHeight: W3C_CSS::LineHeight

    public init(
        family: W3C_CSS::FontFamily,
        size: W3C_CSS::FontSize,
        stretch: W3C_CSS::FontStretch,
        style: W3C_CSS::FontStyle,
        variant: W3C_CSS::FontVariant,
        weight: W3C_CSS::FontWeight,
        lineHeight: W3C_CSS::LineHeight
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

extension WHATWG.HTML.CSS {
    @discardableResult
    @inlinable
    public func font(
        _ font: Font
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<
                    WHATWG.HTML.Styled<
                        WHATWG.HTML.Styled<
                            WHATWG.HTML.Styled<
                                WHATWG.HTML.Styled<
                                    WHATWG.HTML.Styled<Base, FontFamily>,
                                    W3C_CSS::FontSize
                                >,
                                FontStretch
                            >,
                            FontStyle
                        >,
                        FontVariant
                    >,
                    FontWeight
                >,
                LineHeight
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
