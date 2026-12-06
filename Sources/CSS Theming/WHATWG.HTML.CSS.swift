public import CSS_HTML_Rendering
import HTML_Render
import W3C_CSS
public import W3C_CSS_Backgrounds
public import W3C_CSS_Values

extension WHATWG.HTML.CSS {
    /// The border on the sides it names, all four where it names none. A dark-mode colour is
    /// written as one `light-dark()` value, so each side is one declaration.
    @inlinable
    @discardableResult
    @CSS_HTML_Rendering::CSS.Builder
    public func border(
        _ border: CSS.Border?
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        if let border {
            let value = [border.width?.description, border.style?.description, border.color?.value.description]
                .compactMap { $0 }
                .joined(separator: " ")
            let sides: Swift.Set<CSS.Border.Side> = border.sides ?? .init(CSS.Border.Side.allCases)

            if sides.count == CSS.Border.Side.allCases.count {
                base.inline(style: RawProperty<W3C.CSS.Border>(value))
            } else {
                base
                    .inline(style: sides.contains(.top) ? RawProperty<W3C.CSS.BorderTop>(value) : nil)
                    .inline(style: sides.contains(.right) ? RawProperty<W3C.CSS.BorderRight>(value) : nil)
                    .inline(style: sides.contains(.bottom) ? RawProperty<W3C.CSS.BorderBottom>(value) : nil)
                    .inline(style: sides.contains(.left) ? RawProperty<W3C.CSS.BorderLeft>(value) : nil)
            }
        } else {
            base
        }
    }

    @inlinable
    @discardableResult
    public func border(
        _ sides: [CSS.Border.Side] = CSS.Border.Side.allCases,
        width: W3C.CSS.BorderWidth? = nil,
        style: W3C.CSS.LineStyle? = .solid,
        color: CSS.Color? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        self.border(CSS.Border(sides: .init(sides), width: width, style: style, color: color))
    }
}
