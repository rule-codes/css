public import CSS_HTML_Rendering
import CSS_Standard
import HTML_Rendering
public import W3C_CSS_Values

extension HTML.CSS {

    @inlinable
    @discardableResult
    @CSS_HTML_Rendering::CSS.Builder
    public func text(
        align: TextAlign? = nil,
        decoration: TextDecoration? = nil,
        transform: TextTransform? = nil,
        overflow: TextOverflow? = nil
    ) -> HTML.CSS<some HTML.View> {
        base
            .inlineStyle(align)
            .inlineStyle(decoration)
            .inlineStyle(transform)
            .inlineStyle(overflow)
    }
}

extension HTML.CSS {

    @discardableResult
    public func color(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: W3C_CSS_Color.Color.color(darkModeColor.light),
                dark: W3C_CSS_Color.Color.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func color(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        color(DarkModeColor(light: light, dark: dark))
    }

    @discardableResult
    public func backgroundColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: W3C_CSS_Backgrounds.BackgroundColor.color(darkModeColor.light),
                dark: W3C_CSS_Backgrounds.BackgroundColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func backgroundColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        backgroundColor(DarkModeColor(light: light, dark: dark))
    }

    @discardableResult
    public func border(
        width: W3C_CSS_Backgrounds.BorderWidth,
        style: W3C_CSS_Values::LineStyle,
        color: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: W3C_CSS_Backgrounds.Border(width: width, style: style, color: color.light),
                dark: W3C_CSS_Backgrounds.Border(width: width, style: style, color: color.dark)
            )
        )
    }
}

extension HTML.CSS {

    @discardableResult
    public func accentColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::AccentColor.color(darkModeColor.light),
                dark: CSS_Standard::AccentColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func accentColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        accentColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderBlockColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderBlockColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderBlockColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderBlockColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderBlockColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderBlockEndColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderBlockEndColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderBlockEndColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderBlockEndColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderBlockEndColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderBlockStartColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderBlockStartColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderBlockStartColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderBlockStartColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderBlockStartColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderBottomColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderBottomColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderBottomColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderBottomColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderBottomColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderInlineColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderInlineColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderInlineColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderInlineColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderInlineColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderInlineEndColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderInlineEndColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderInlineEndColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderInlineEndColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderInlineEndColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderInlineStartColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderInlineStartColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderInlineStartColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderInlineStartColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderInlineStartColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderLeftColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderLeftColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderLeftColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderLeftColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderLeftColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderRightColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderRightColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderRightColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderRightColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderRightColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func borderTopColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::BorderTopColor.color(darkModeColor.light),
                dark: CSS_Standard::BorderTopColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func borderTopColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        borderTopColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func caretColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::CaretColor.color(darkModeColor.light),
                dark: CSS_Standard::CaretColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func caretColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        caretColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func columnRuleColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::ColumnRuleColor.color(darkModeColor.light),
                dark: CSS_Standard::ColumnRuleColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func columnRuleColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        columnRuleColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func fill(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::Fill.color(darkModeColor.light),
                dark: CSS_Standard::Fill.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func fill(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        fill(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func floodColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::FloodColor.color(darkModeColor.light),
                dark: CSS_Standard::FloodColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func floodColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        floodColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func lightingColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::LightingColor.color(darkModeColor.light),
                dark: CSS_Standard::LightingColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func lightingColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        lightingColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func outlineColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::OutlineColor.color(darkModeColor.light),
                dark: CSS_Standard::OutlineColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func outlineColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        outlineColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func stopColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::StopColor.color(darkModeColor.light),
                dark: CSS_Standard::StopColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func stopColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        stopColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func stroke(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::Stroke.color(darkModeColor.light),
                dark: CSS_Standard::Stroke.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func stroke(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        stroke(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func textDecorationColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::TextDecorationColor.color(darkModeColor.light),
                dark: CSS_Standard::TextDecorationColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func textDecorationColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        textDecorationColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @discardableResult
    public func textEmphasisColor(
        _ darkModeColor: DarkModeColor
    ) -> HTML.CSS<some HTML.View> {
        HTML.CSS<_>(
            base: base.inlineStyle(
                light: CSS_Standard::TextEmphasisColor.color(darkModeColor.light),
                dark: CSS_Standard::TextEmphasisColor.color(darkModeColor.dark)
            )
        )
    }

    @discardableResult
    public func textEmphasisColor(
        light: CSS_Standard::Color.Value,
        dark: CSS_Standard::Color.Value
    ) -> HTML.CSS<some HTML.View> {
        textEmphasisColor(DarkModeColor(light: light, dark: dark))
    }
}

extension HTML.CSS {

    @inlinable
    @discardableResult
    public func frame(
        width: CSS_Standard::Width? = nil,
        height: CSS_Standard::Height? = nil,
        minWidth: MinWidth? = nil,
        minHeight: MinHeight? = nil,
        maxWidth: MaxWidth? = nil,
        maxHeight: MaxHeight? = nil
    ) -> HTML.CSS<some HTML.View> {
        var result = HTML.AnyView(base)

        if let width {
            result = HTML.AnyView(result.inlineStyle(width))
        }
        if let height {
            result = HTML.AnyView(result.inlineStyle(height))
        }
        if let minWidth {
            result = HTML.AnyView(result.inlineStyle(minWidth))
        }
        if let minHeight {
            result = HTML.AnyView(result.inlineStyle(minHeight))
        }
        if let maxWidth {
            result = HTML.AnyView(result.inlineStyle(maxWidth))
        }
        if let maxHeight {
            result = HTML.AnyView(result.inlineStyle(maxHeight))
        }

        return HTML.CSS<HTML.AnyView>(base: result)
    }
}

extension HTML.CSS {

    @inlinable
    @discardableResult
    public func gridContainer(
        columns: GridTemplateColumns? = nil,
        rows: GridTemplateRows? = nil,
        gap: Gap? = nil,
        rowGap: RowGap? = nil,
        columnGap: ColumnGap? = nil,
        justifyItems: JustifyItems? = nil,
        alignItems: AlignItems? = nil
    ) -> HTML.CSS<some HTML.View> {
        var result = HTML.AnyView(base.inlineStyle(Display.grid))

        if let columns {
            result = HTML.AnyView(result.inlineStyle(columns))
        }
        if let rows {
            result = HTML.AnyView(result.inlineStyle(rows))
        }
        if let gap {
            result = HTML.AnyView(result.inlineStyle(gap))
        }
        if let rowGap {
            result = HTML.AnyView(result.inlineStyle(rowGap))
        }
        if let columnGap {
            result = HTML.AnyView(result.inlineStyle(columnGap))
        }
        if let justifyItems {
            result = HTML.AnyView(result.inlineStyle(justifyItems))
        }
        if let alignItems {
            result = HTML.AnyView(result.inlineStyle(alignItems))
        }

        return HTML.CSS<HTML.AnyView>(base: result)
    }
}

extension HTML.CSS {

    @inlinable
    @discardableResult
    public func gridItem(
        column: GridColumn? = nil,
        row: GridRow? = nil,
        columnStart: GridColumnStart? = nil,
        columnEnd: GridColumnEnd? = nil,
        rowStart: GridRowStart? = nil,
        rowEnd: GridRowEnd? = nil,
        justifySelf: JustifySelf? = nil,
        alignSelf: AlignSelf? = nil
    ) -> HTML.CSS<some HTML.View> {
        var result = HTML.AnyView(base)

        if let column {
            result = HTML.AnyView(result.inlineStyle(column))
        }
        if let row {
            result = HTML.AnyView(result.inlineStyle(row))
        }
        if let columnStart {
            result = HTML.AnyView(result.inlineStyle(columnStart))
        }
        if let columnEnd {
            result = HTML.AnyView(result.inlineStyle(columnEnd))
        }
        if let rowStart {
            result = HTML.AnyView(result.inlineStyle(rowStart))
        }
        if let rowEnd {
            result = HTML.AnyView(result.inlineStyle(rowEnd))
        }
        if let justifySelf {
            result = HTML.AnyView(result.inlineStyle(justifySelf))
        }
        if let alignSelf {
            result = HTML.AnyView(result.inlineStyle(alignSelf))
        }

        return HTML.CSS<HTML.AnyView>(base: result)
    }
}

extension HTML.CSS {

    @inlinable
    @discardableResult
    public func positioned(
        _ position: W3C_CSS_Positioning.Position,
        top: Top? = nil,
        right: Right? = nil,
        bottom: Bottom? = nil,
        left: Left? = nil,
        zIndex: ZIndex? = nil
    ) -> HTML.CSS<some HTML.View> {
        var result = HTML.AnyView(base.inlineStyle(position))

        if let top {
            result = HTML.AnyView(result.inlineStyle(top))
        }
        if let right {
            result = HTML.AnyView(result.inlineStyle(right))
        }
        if let bottom {
            result = HTML.AnyView(result.inlineStyle(bottom))
        }
        if let left {
            result = HTML.AnyView(result.inlineStyle(left))
        }
        if let zIndex {
            result = HTML.AnyView(result.inlineStyle(zIndex))
        }

        return HTML.CSS<HTML.AnyView>(base: result)
    }

    @inlinable
    @discardableResult
    public func absoluteFill() -> HTML.CSS<some HTML.View> {
        self.positioned(
            .absolute,
            top: .px(0),
            right: .px(0),
            bottom: .px(0),
            left: .px(0)
        )
    }
}

extension HTML.CSS {

    @inlinable
    @discardableResult
    public func spacing(
        padding: Padding? = nil,
        margin: Margin? = nil
    ) -> HTML.CSS<some HTML.View> {
        var result = HTML.AnyView(base)

        if let padding {
            result = HTML.AnyView(result.inlineStyle(padding))
        }
        if let margin {
            result = HTML.AnyView(result.inlineStyle(margin))
        }

        return HTML.CSS<HTML.AnyView>(base: result)
    }
}

extension HTML.CSS {

    @discardableResult
    @inlinable
    public func flexContainer(
        direction: FlexDirection? = nil,
        wrap: FlexWrap? = nil,
        justification: JustifyContent? = nil,
        itemAlignment: AlignItems? = nil,
        rowGap: RowGap? = nil,
        columnGap: ColumnGap? = nil
    )
        -> HTML.CSS<
            HTML.Styled<
                HTML.Styled<
                    HTML.Styled<
                        HTML.Styled<
                            HTML.Styled<
                                HTML.Styled<HTML.Styled<Base, Display>, FlexDirection>, FlexWrap
                            >, JustifyContent
                        >, AlignItems
                    >, RowGap
                >, ColumnGap
            >
        >
    {
        self
            .display(.flex)
            .inlineStyle(direction)
            .inlineStyle(wrap)
            .inlineStyle(justification)
            .inlineStyle(itemAlignment)
            .inlineStyle(rowGap)
            .inlineStyle(columnGap)
    }

    @discardableResult
    @inlinable
    public func flexItem(
        grow: FlexGrow? = nil,
        shrink: FlexShrink? = nil,
        basis: FlexBasis? = nil
    ) -> HTML.CSS<HTML.Styled<HTML.Styled<HTML.Styled<Base, FlexGrow>, FlexShrink>, FlexBasis>> {
        self
            .inlineStyle(grow)
            .inlineStyle(shrink)
            .inlineStyle(basis)
    }
}

extension HTML.CSS {

    /// A position with its insets, each declared only where it is given.
    @discardableResult
    @inlinable
    public func position(
        _ value: W3C_CSS_Positioning.Position,
        top: Top? = nil,
        right: Right? = nil,
        bottom: Bottom? = nil,
        left: Left? = nil
    )
        -> HTML.CSS<
            HTML.Styled<
                HTML.Styled<
                    HTML.Styled<
                        HTML.Styled<HTML.Styled<Base, W3C_CSS_Positioning.Position>, Top>, Left
                    >, Right
                >, Bottom
            >
        >
    {
        self
            .inlineStyle(value)
            .inlineStyle(top)
            .inlineStyle(left)
            .inlineStyle(right)
            .inlineStyle(bottom)
    }
}
