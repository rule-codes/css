public import CSS_HTML_Rendering
public import CSS_Standard
import HTML_Rendering

extension HTML.CSS {
    /// The border on the sides it names, all four where it names none. A dark-mode colour is
    /// written as one `light-dark()` value, so each side is one declaration.
    @inlinable
    @discardableResult
    @CSS_HTML_Rendering::CSS.Builder
    public func border(
        _ border: Border?
    ) -> HTML.CSS<some HTML.View> {
        if let border {
            let value = [border.width?.description, border.style?.description, border.color?.value.description]
                .compactMap { $0 }
                .joined(separator: " ")
            let sides: Swift.Set<Border.Side> = border.sides ?? .init(Border.Side.allCases)

            if sides.count == Border.Side.allCases.count {
                base.inlineStyle(RawProperty<W3C_CSS_Backgrounds.Border>(value))
            } else {
                base
                    .inlineStyle(sides.contains(.top) ? RawProperty<BorderTop>(value) : nil)
                    .inlineStyle(sides.contains(.right) ? RawProperty<BorderRight>(value) : nil)
                    .inlineStyle(sides.contains(.bottom) ? RawProperty<BorderBottom>(value) : nil)
                    .inlineStyle(sides.contains(.left) ? RawProperty<BorderLeft>(value) : nil)
            }
        } else {
            base
        }
    }

    @inlinable
    @discardableResult
    public func border(
        _ sides: [Border.Side] = Border.Side.allCases,
        width: BorderWidth? = nil,
        style: CSS_Standard::LineStyle? = .solid,
        color: DarkModeColor? = nil
    ) -> HTML.CSS<some HTML.View> {
        self.border(Border(sides: .init(sides), width: width, style: style, color: color))
    }
}

extension HTML.CSS {
    @inlinable
    @discardableResult
    public func borderTop(
        width: BorderWidth? = nil,
        style: CSS_Standard::LineStyle? = .solid,
        color: DarkModeColor? = nil
    ) -> HTML.CSS<some HTML.View> {
        self.border([.top], width: width, style: style, color: color)
    }

    @inlinable
    @discardableResult
    public func borderBottom(
        width: BorderWidth? = nil,
        style: CSS_Standard::LineStyle? = .solid,
        color: DarkModeColor? = nil
    ) -> HTML.CSS<some HTML.View> {
        self.border([.bottom], width: width, style: style, color: color)
    }

    @inlinable
    @discardableResult
    public func borderLeft(
        width: BorderWidth? = nil,
        style: CSS_Standard::LineStyle? = .solid,
        color: DarkModeColor? = nil
    ) -> HTML.CSS<some HTML.View> {
        self.border([.left], width: width, style: style, color: color)
    }

    @inlinable
    @discardableResult
    public func borderRight(
        width: BorderWidth? = nil,
        style: CSS_Standard::LineStyle? = .solid,
        color: DarkModeColor? = nil
    ) -> HTML.CSS<some HTML.View> {
        self.border([.right], width: width, style: style, color: color)
    }
}
