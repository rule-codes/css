public import CSS_HTML_Rendering
public import CSS_Standard
import HTML_Rendering

extension HTML.CSS {
    @inlinable
    @discardableResult
    @CSS_HTML_Rendering::CSS.Builder
    public func border(
        _ border: Border?
    ) -> HTML.CSS<some HTML.View> {
        if let border {

            let borderStyle =
                "\(border.width?.description ?? "") \(border.style?.description ?? "")"
            let lightColor = border.color?.light.description ?? ""
            let darkColor = border.color?.dark.description ?? ""
            let isSingleColor = border.color?.isSingleColor ?? true
            let sides: Swift.Set<Border.Side> = border.sides ?? .init(Border.Side.allCases)
            let isAllSides = sides.count == Border.Side.allCases.count

            if isAllSides {

                if isSingleColor {
                    base.inlineStyle(
                        RawProperty<W3C_CSS_Backgrounds.Border>("\(borderStyle) \(lightColor)")
                    )
                } else {
                    base.inlineStyle(
                        light: RawProperty<W3C_CSS_Backgrounds.Border>("\(borderStyle) \(lightColor)"),
                        dark: RawProperty<W3C_CSS_Backgrounds.Border>("\(borderStyle) \(darkColor)")
                    )
                }
            } else {

                borderSidesView(
                    sides: sides,
                    borderStyle: borderStyle,
                    lightColor: lightColor,
                    darkColor: darkColor,
                    isSingleColor: isSingleColor
                )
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

    @usableFromInline
    @CSS_HTML_Rendering::CSS.Builder
    func borderSidesView(
        sides: Swift.Set<Border.Side>,
        borderStyle: String,
        lightColor: String,
        darkColor: String,
        isSingleColor: Bool
    ) -> HTML.CSS<some HTML.View> {
        base
            .applyBorderSide(
                shouldApply: sides.contains(Border.Side.top),
                property: BorderTop.self,
                borderStyle: borderStyle,
                lightColor: lightColor,
                darkColor: darkColor,
                isSingleColor: isSingleColor
            )
            .applyBorderSide(
                shouldApply: sides.contains(Border.Side.right),
                property: BorderRight.self,
                borderStyle: borderStyle,
                lightColor: lightColor,
                darkColor: darkColor,
                isSingleColor: isSingleColor
            )
            .applyBorderSide(
                shouldApply: sides.contains(Border.Side.bottom),
                property: BorderBottom.self,
                borderStyle: borderStyle,
                lightColor: lightColor,
                darkColor: darkColor,
                isSingleColor: isSingleColor
            )
            .applyBorderSide(
                shouldApply: sides.contains(Border.Side.left),
                property: BorderLeft.self,
                borderStyle: borderStyle,
                lightColor: lightColor,
                darkColor: darkColor,
                isSingleColor: isSingleColor
            )
    }
}

extension HTML.View {

    @inlinable
    @HTML.Builder
    func applyBorderSide<P: W3C_CSS_Shared.Property>(
        shouldApply: Bool,
        property: P.Type,
        borderStyle: String,
        lightColor: String,
        darkColor: String,
        isSingleColor: Bool
    ) -> some HTML.View {
        if shouldApply {
            if isSingleColor {
                self.inlineStyle(RawProperty<P>("\(borderStyle) \(lightColor)"))
            } else {
                self.inlineStyle(
                    light: RawProperty<P>("\(borderStyle) \(lightColor)"),
                    dark: RawProperty<P>("\(borderStyle) \(darkColor)")
                )
            }
        } else {
            self
        }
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
