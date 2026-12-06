public import CSS_HTML_Rendering
import HTML_Render
import W3C_CSS
public import W3C_CSS_Alignment
public import W3C_CSS_Backgrounds
public import W3C_CSS_Box_Model
public import W3C_CSS_Color
public import W3C_CSS_Display
public import W3C_CSS_Flexbox
public import W3C_CSS_Grid
public import W3C_CSS_Images
public import W3C_CSS_Logical
public import W3C_CSS_Multicolumn
public import W3C_CSS_Positioning
public import W3C_CSS_Text
public import W3C_CSS_Text_Decoration
public import W3C_CSS_UI
public import W3C_CSS_Values

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    @CSS_HTML_Rendering::CSS.Builder
    public func text(
        align: W3C.CSS.TextAlign? = nil,
        decoration: W3C.CSS.TextDecoration? = nil,
        transform: W3C.CSS.TextTransform? = nil,
        overflow: W3C.CSS.TextOverflow? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        base
            .inline(style: align)
            .inline(style: decoration)
            .inline(style: transform)
            .inline(style: overflow)
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func color(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Color.Property>> {
        inlineStyle(W3C.CSS.Color.Property.color(darkModeColor.value))
    }

    @discardableResult
    public func color(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Color.Property>> {
        color(DarkModeColor(light: light, dark: dark))
    }

    @discardableResult
    public func backgroundColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundColor>> {
        inlineStyle(W3C.CSS.BackgroundColor.color(darkModeColor.value))
    }

    @discardableResult
    public func backgroundColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BackgroundColor>> {
        backgroundColor(DarkModeColor(light: light, dark: dark))
    }

    @discardableResult
    public func border(
        width: W3C.CSS.BorderWidth,
        style: W3C.CSS.LineStyle,
        color: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Border>> {
        inlineStyle(W3C.CSS.Border(width: width, style: style, color: color.value))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func accentColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AccentColor>> {
        inlineStyle(W3C.CSS.AccentColor.color(darkModeColor.value))
    }

    @discardableResult
    public func accentColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.AccentColor>> {
        accentColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderBlockColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockColor>> {
        inlineStyle(W3C.CSS.BorderBlockColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderBlockColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockColor>> {
        borderBlockColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderBlockEndColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockEndColor>> {
        inlineStyle(W3C.CSS.BorderBlockEndColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderBlockEndColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockEndColor>> {
        borderBlockEndColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderBlockStartColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockStartColor>> {
        inlineStyle(W3C.CSS.BorderBlockStartColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderBlockStartColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBlockStartColor>> {
        borderBlockStartColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderBottomColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBottomColor>> {
        inlineStyle(W3C.CSS.BorderBottomColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderBottomColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderBottomColor>> {
        borderBottomColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderColor>> {
        inlineStyle(W3C.CSS.BorderColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderColor>> {
        borderColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderInlineColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineColor>> {
        inlineStyle(W3C.CSS.BorderInlineColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderInlineColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineColor>> {
        borderInlineColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderInlineEndColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineEndColor>> {
        inlineStyle(W3C.CSS.BorderInlineEndColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderInlineEndColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineEndColor>> {
        borderInlineEndColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderInlineStartColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineStartColor>> {
        inlineStyle(W3C.CSS.BorderInlineStartColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderInlineStartColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderInlineStartColor>> {
        borderInlineStartColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderLeftColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderLeftColor>> {
        inlineStyle(W3C.CSS.BorderLeftColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderLeftColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderLeftColor>> {
        borderLeftColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderRightColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderRightColor>> {
        inlineStyle(W3C.CSS.BorderRightColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderRightColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderRightColor>> {
        borderRightColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderTopColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderTopColor>> {
        inlineStyle(W3C.CSS.BorderTopColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderTopColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.BorderTopColor>> {
        borderTopColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func caretColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.CaretColor>> {
        inlineStyle(W3C.CSS.CaretColor.color(darkModeColor.value))
    }

    @discardableResult
    public func caretColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.CaretColor>> {
        caretColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func columnRuleColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnRuleColor>> {
        inlineStyle(W3C.CSS.ColumnRuleColor.color(darkModeColor.value))
    }

    @discardableResult
    public func columnRuleColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.ColumnRuleColor>> {
        columnRuleColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func fill(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Fill>> {
        inlineStyle(W3C.CSS.Fill.color(darkModeColor.value))
    }

    @discardableResult
    public func fill(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Fill>> {
        fill(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func floodColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FloodColor>> {
        inlineStyle(W3C.CSS.FloodColor.color(darkModeColor.value))
    }

    @discardableResult
    public func floodColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.FloodColor>> {
        floodColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func lightingColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LightingColor>> {
        inlineStyle(W3C.CSS.LightingColor.color(darkModeColor.value))
    }

    @discardableResult
    public func lightingColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.LightingColor>> {
        lightingColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func outlineColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OutlineColor>> {
        inlineStyle(W3C.CSS.OutlineColor.color(darkModeColor.value))
    }

    @discardableResult
    public func outlineColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.OutlineColor>> {
        outlineColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func stopColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StopColor>> {
        inlineStyle(W3C.CSS.StopColor.color(darkModeColor.value))
    }

    @discardableResult
    public func stopColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.StopColor>> {
        stopColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func stroke(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Stroke>> {
        inlineStyle(W3C.CSS.Stroke.color(darkModeColor.value))
    }

    @discardableResult
    public func stroke(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.Stroke>> {
        stroke(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func textDecorationColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecorationColor>> {
        inlineStyle(W3C.CSS.TextDecorationColor.color(darkModeColor.value))
    }

    @discardableResult
    public func textDecorationColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextDecorationColor>> {
        textDecorationColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func textEmphasisColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextEmphasisColor>> {
        inlineStyle(W3C.CSS.TextEmphasisColor.color(darkModeColor.value))
    }

    @discardableResult
    public func textEmphasisColor(
        light: W3C.CSS.Color,
        dark: W3C.CSS.Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C.CSS.TextEmphasisColor>> {
        textEmphasisColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    public func frame(
        width: W3C.CSS.Width? = nil,
        height: W3C.CSS.Height? = nil,
        minWidth: W3C.CSS.MinWidth? = nil,
        minHeight: W3C.CSS.MinHeight? = nil,
        maxWidth: W3C.CSS.MaxWidth? = nil,
        maxHeight: W3C.CSS.MaxHeight? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base)

        if let width {
            result = WHATWG.HTML.AnyView(result.inline(style: width))
        }
        if let height {
            result = WHATWG.HTML.AnyView(result.inline(style: height))
        }
        if let minWidth {
            result = WHATWG.HTML.AnyView(result.inline(style: minWidth))
        }
        if let minHeight {
            result = WHATWG.HTML.AnyView(result.inline(style: minHeight))
        }
        if let maxWidth {
            result = WHATWG.HTML.AnyView(result.inline(style: maxWidth))
        }
        if let maxHeight {
            result = WHATWG.HTML.AnyView(result.inline(style: maxHeight))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    public func gridContainer(
        columns: W3C.CSS.GridTemplateColumns? = nil,
        rows: W3C.CSS.GridTemplateRows? = nil,
        gap: W3C.CSS.Gap? = nil,
        rowGap: W3C.CSS.RowGap? = nil,
        columnGap: W3C.CSS.ColumnGap? = nil,
        justifyItems: W3C.CSS.JustifyItems? = nil,
        alignItems: W3C.CSS.AlignItems? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base.inline(style: W3C.CSS.Display.grid))

        if let columns {
            result = WHATWG.HTML.AnyView(result.inline(style: columns))
        }
        if let rows {
            result = WHATWG.HTML.AnyView(result.inline(style: rows))
        }
        if let gap {
            result = WHATWG.HTML.AnyView(result.inline(style: gap))
        }
        if let rowGap {
            result = WHATWG.HTML.AnyView(result.inline(style: rowGap))
        }
        if let columnGap {
            result = WHATWG.HTML.AnyView(result.inline(style: columnGap))
        }
        if let justifyItems {
            result = WHATWG.HTML.AnyView(result.inline(style: justifyItems))
        }
        if let alignItems {
            result = WHATWG.HTML.AnyView(result.inline(style: alignItems))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    public func gridItem(
        column: W3C.CSS.GridColumn? = nil,
        row: W3C.CSS.GridRow? = nil,
        columnStart: W3C.CSS.GridColumnStart? = nil,
        columnEnd: W3C.CSS.GridColumnEnd? = nil,
        rowStart: W3C.CSS.GridRowStart? = nil,
        rowEnd: W3C.CSS.GridRowEnd? = nil,
        justifySelf: W3C.CSS.JustifySelf? = nil,
        alignSelf: W3C.CSS.AlignSelf? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base)

        if let column {
            result = WHATWG.HTML.AnyView(result.inline(style: column))
        }
        if let row {
            result = WHATWG.HTML.AnyView(result.inline(style: row))
        }
        if let columnStart {
            result = WHATWG.HTML.AnyView(result.inline(style: columnStart))
        }
        if let columnEnd {
            result = WHATWG.HTML.AnyView(result.inline(style: columnEnd))
        }
        if let rowStart {
            result = WHATWG.HTML.AnyView(result.inline(style: rowStart))
        }
        if let rowEnd {
            result = WHATWG.HTML.AnyView(result.inline(style: rowEnd))
        }
        if let justifySelf {
            result = WHATWG.HTML.AnyView(result.inline(style: justifySelf))
        }
        if let alignSelf {
            result = WHATWG.HTML.AnyView(result.inline(style: alignSelf))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    public func positioned(
        _ position: W3C.CSS.Position.Property,
        top: W3C.CSS.Top? = nil,
        right: W3C.CSS.Right? = nil,
        bottom: W3C.CSS.Bottom? = nil,
        left: W3C.CSS.Left? = nil,
        zIndex: W3C.CSS.ZIndex? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base.inline(style: position))

        if let top {
            result = WHATWG.HTML.AnyView(result.inline(style: top))
        }
        if let right {
            result = WHATWG.HTML.AnyView(result.inline(style: right))
        }
        if let bottom {
            result = WHATWG.HTML.AnyView(result.inline(style: bottom))
        }
        if let left {
            result = WHATWG.HTML.AnyView(result.inline(style: left))
        }
        if let zIndex {
            result = WHATWG.HTML.AnyView(result.inline(style: zIndex))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }

    @inlinable
    @discardableResult
    public func absoluteFill() -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        self.positioned(
            .absolute,
            top: .px(0),
            right: .px(0),
            bottom: .px(0),
            left: .px(0)
        )
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    public func spacing(
        padding: W3C.CSS.Padding? = nil,
        margin: W3C.CSS.Margin? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base)

        if let padding {
            result = WHATWG.HTML.AnyView(result.inline(style: padding))
        }
        if let margin {
            result = WHATWG.HTML.AnyView(result.inline(style: margin))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    @inlinable
    public func flexContainer(
        direction: W3C.CSS.FlexDirection? = nil,
        wrap: W3C.CSS.FlexWrap? = nil,
        justification: W3C.CSS.JustifyContent? = nil,
        itemAlignment: W3C.CSS.AlignItems? = nil,
        rowGap: W3C.CSS.RowGap? = nil,
        columnGap: W3C.CSS.ColumnGap? = nil
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<
                    WHATWG.HTML.Styled<
                        WHATWG.HTML.Styled<
                            WHATWG.HTML.Styled<
                                WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.Display>, W3C.CSS.FlexDirection>, W3C.CSS.FlexWrap
                            >, W3C.CSS.JustifyContent
                        >, W3C.CSS.AlignItems
                    >, W3C.CSS.RowGap
                >, W3C.CSS.ColumnGap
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
        grow: W3C.CSS.FlexGrow? = nil,
        shrink: W3C.CSS.FlexShrink? = nil,
        basis: W3C.CSS.FlexBasis? = nil
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.FlexGrow>, W3C.CSS.FlexShrink>, W3C.CSS.FlexBasis>> {
        self
            .inlineStyle(grow)
            .inlineStyle(shrink)
            .inlineStyle(basis)
    }
}

extension WHATWG.HTML.CSS {

    /// A position with its insets, each declared only where it is given.
    @discardableResult
    @inlinable
    public func position(
        _ value: W3C.CSS.Position.Property,
        top: W3C.CSS.Top? = nil,
        right: W3C.CSS.Right? = nil,
        bottom: W3C.CSS.Bottom? = nil,
        left: W3C.CSS.Left? = nil
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<
                    WHATWG.HTML.Styled<
                        WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.Position.Property>, W3C.CSS.Top>, W3C.CSS.Left
                    >, W3C.CSS.Right
                >, W3C.CSS.Bottom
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

extension WHATWG.HTML.CSS {

    /// `margin-block` and `margin-inline`: the same margin at both ends of each axis.
    @discardableResult
    @inlinable
    public func margin(
        block: W3C.CSS.LengthPercentage? = nil,
        inline: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.MarginBlock>, W3C.CSS.MarginInline>> {
        WHATWG.HTML.CSS<_>(
            base:
                base
                .inline(style: block.map { W3C.CSS.MarginBlock.uniform($0) })
                .inline(style: inline.map { W3C.CSS.MarginInline.single(.lengthPercentage($0)) })
        )
    }

    @discardableResult
    @inlinable
    public func margin(
        blockStart: W3C.CSS.LengthPercentage? = nil,
        blockEnd: W3C.CSS.LengthPercentage? = nil,
        inlineStart: W3C.CSS.LengthPercentage? = nil,
        inlineEnd: W3C.CSS.LengthPercentage? = nil
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.MarginBlockStart>, W3C.CSS.MarginBlockEnd>, W3C.CSS.MarginInlineStart>, W3C.CSS.MarginInlineEnd>
        >
    {
        WHATWG.HTML.CSS<_>(
            base:
                base
                .inline(style: blockStart.map { W3C.CSS.MarginBlockStart.lengthPercentage($0) })
                .inline(style: blockEnd.map { W3C.CSS.MarginBlockEnd.lengthPercentage($0) })
                .inline(style: inlineStart.map { W3C.CSS.MarginInlineStart.lengthPercentage($0) })
                .inline(style: inlineEnd.map { W3C.CSS.MarginInlineEnd.lengthPercentage($0) })
        )
    }

    /// `padding-block` and `padding-inline`: the same padding at both ends of each axis.
    @discardableResult
    @inlinable
    public func padding(
        block: W3C.CSS.LengthPercentage? = nil,
        inline: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingBlock>, W3C.CSS.PaddingInline>> {
        WHATWG.HTML.CSS<_>(
            base:
                base
                .inline(style: block.map { W3C.CSS.PaddingBlock.uniform($0) })
                .inline(style: inline.map { W3C.CSS.PaddingInline.uniform($0) })
        )
    }

    @discardableResult
    @inlinable
    public func padding(
        blockStart: W3C.CSS.LengthPercentage? = nil,
        blockEnd: W3C.CSS.LengthPercentage? = nil,
        inlineStart: W3C.CSS.LengthPercentage? = nil,
        inlineEnd: W3C.CSS.LengthPercentage? = nil
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingBlockStart>, W3C.CSS.PaddingBlockEnd>, W3C.CSS.PaddingInlineStart>, W3C.CSS.PaddingInlineEnd
            >
        >
    {
        WHATWG.HTML.CSS<_>(
            base:
                base
                .inline(style: blockStart.map { W3C.CSS.PaddingBlockStart.lengthPercentage($0) })
                .inline(style: blockEnd.map { W3C.CSS.PaddingBlockEnd.lengthPercentage($0) })
                .inline(style: inlineStart.map { W3C.CSS.PaddingInlineStart.lengthPercentage($0) })
                .inline(style: inlineEnd.map { W3C.CSS.PaddingInlineEnd.lengthPercentage($0) })
        )
    }
}

extension WHATWG.HTML.CSS {

    /// The position, and the insets from the flow-relative sides of the containing block.
    @discardableResult
    @inlinable
    public func positioned(
        _ position: W3C.CSS.Position.Property,
        insetBlockStart: W3C.CSS.InsetBlockStart? = nil,
        insetBlockEnd: W3C.CSS.InsetBlockEnd? = nil,
        insetInlineStart: W3C.CSS.InsetInlineStart? = nil,
        insetInlineEnd: W3C.CSS.InsetInlineEnd? = nil,
        zIndex: W3C.CSS.ZIndex? = nil
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<
                    WHATWG.HTML.Styled<
                        WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.Position.Property>, W3C.CSS.InsetBlockStart>, W3C.CSS.InsetBlockEnd>, W3C.CSS.InsetInlineStart
                    >, W3C.CSS.InsetInlineEnd
                >, W3C.CSS.ZIndex
            >
        >
    {
        WHATWG.HTML.CSS<_>(
            base:
                base
                .inline(style: position)
                .inline(style: insetBlockStart)
                .inline(style: insetBlockEnd)
                .inline(style: insetInlineStart)
                .inline(style: insetInlineEnd)
                .inline(style: zIndex)
        )
    }

    /// The size along each axis, and its bounds.
    @discardableResult
    @inlinable
    public func frame(
        inlineSize: W3C.CSS.InlineSize? = nil,
        blockSize: W3C.CSS.BlockSize? = nil,
        minInlineSize: W3C.CSS.MinInlineSize? = nil,
        minBlockSize: W3C.CSS.MinBlockSize? = nil,
        maxInlineSize: W3C.CSS.MaxInlineSize? = nil,
        maxBlockSize: W3C.CSS.MaxBlockSize? = nil
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<
                    WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.InlineSize>, W3C.CSS.BlockSize>, W3C.CSS.MinInlineSize>, W3C.CSS.MinBlockSize>,
                    W3C.CSS.MaxInlineSize
                >, W3C.CSS.MaxBlockSize
            >
        >
    {
        WHATWG.HTML.CSS<_>(
            base:
                base
                .inline(style: inlineSize)
                .inline(style: blockSize)
                .inline(style: minInlineSize)
                .inline(style: minBlockSize)
                .inline(style: maxInlineSize)
                .inline(style: maxBlockSize)
        )
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    @inlinable
    @CSS_HTML_Rendering::CSS.Builder
    public func margin(
        top: W3C.CSS.LengthPercentage? = nil,
        right: W3C.CSS.LengthPercentage? = nil,
        bottom: W3C.CSS.LengthPercentage? = nil,
        left: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {

        if let top, let right, let bottom, let left {

            if top == right && right == bottom && bottom == left {
                base.inline(
                    style: W3C.CSS.Margin.all(top)
                )
            } else if top == bottom && right == left {
                base.inline(
                    style: W3C.CSS.Margin.verticalHorizontal(top, right)
                )
            } else {
                base.inline(
                    style: W3C.CSS.Margin.sides(
                        .lengthPercentage(top),
                        .lengthPercentage(right),
                        .lengthPercentage(bottom),
                        .lengthPercentage(left)
                    )
                )
            }
        } else {
            base
                .inline(style: top.map { W3C.CSS.MarginTop.lengthPercentage($0) })
                .inline(style: right.map { W3C.CSS.MarginRight.lengthPercentage($0) })
                .inline(style: bottom.map { W3C.CSS.MarginBottom.lengthPercentage($0) })
                .inline(style: left.map { W3C.CSS.MarginLeft.lengthPercentage($0) })
        }
    }

    @discardableResult
    @inlinable
    @CSS_HTML_Rendering::CSS.Builder
    public func margin(
        vertical: W3C.CSS.LengthPercentage? = nil,
        horizontal: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {

        if let vertical, let horizontal {
            base.inline(
                style: W3C.CSS.Margin.verticalHorizontal(vertical, horizontal)
            )
        } else if let vertical {

            base
                .inline(style: W3C.CSS.MarginTop.lengthPercentage(vertical))
                .inline(style: W3C.CSS.MarginBottom.lengthPercentage(vertical))
        } else if let horizontal {

            base
                .inline(style: W3C.CSS.MarginRight.lengthPercentage(horizontal))
                .inline(style: W3C.CSS.MarginLeft.lengthPercentage(horizontal))
        } else {
            base
        }
    }

    @discardableResult
    @inlinable
    @CSS_HTML_Rendering::CSS.Builder
    public func margin(
        top: W3C.CSS.LengthPercentage? = nil,
        horizontal: W3C.CSS.LengthPercentage? = nil,
        bottom: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {

        if let top, let horizontal, let bottom {
            base.inline(
                style: W3C.CSS.Margin.topHorizontalBottom(
                    .lengthPercentage(top),
                    horizontal,
                    .lengthPercentage(bottom)
                )
            )
        } else {

            base
                .inline(style: top.map { W3C.CSS.MarginTop.lengthPercentage($0) })
                .inline(style: horizontal.map { W3C.CSS.MarginRight.lengthPercentage($0) })
                .inline(style: bottom.map { W3C.CSS.MarginBottom.lengthPercentage($0) })
                .inline(style: horizontal.map { W3C.CSS.MarginLeft.lengthPercentage($0) })
        }
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    @inlinable
    @CSS_HTML_Rendering::CSS.Builder
    public func padding(
        top: W3C.CSS.LengthPercentage? = nil,
        right: W3C.CSS.LengthPercentage? = nil,
        bottom: W3C.CSS.LengthPercentage? = nil,
        left: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {

        if let top, let right, let bottom, let left {

            if top == right && right == bottom && bottom == left {
                base.inline(
                    style: W3C.CSS.Padding.all(top)
                )
            } else if top == bottom && right == left {
                base.inline(
                    style: W3C.CSS.Padding.verticalHorizontal(top, right)
                )
            } else {
                base.inline(
                    style: W3C.CSS.Padding.sides(top, right, bottom, left)
                )
            }
        } else {
            base
                .inline(style: top.map { W3C.CSS.PaddingTop.lengthPercentage($0) })
                .inline(style: right.map { W3C.CSS.PaddingRight.lengthPercentage($0) })
                .inline(style: bottom.map { W3C.CSS.PaddingBottom.lengthPercentage($0) })
                .inline(style: left.map { W3C.CSS.PaddingLeft.lengthPercentage($0) })
        }
    }

    @discardableResult
    @inlinable
    @CSS_HTML_Rendering::CSS.Builder
    public func padding(
        vertical: W3C.CSS.LengthPercentage? = nil,
        horizontal: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {

        if let vertical, let horizontal {
            base.inline(
                style: W3C.CSS.Padding.verticalHorizontal(vertical, horizontal)
            )
        } else if let vertical {

            base
                .inline(style: W3C.CSS.PaddingTop.lengthPercentage(vertical))
                .inline(style: W3C.CSS.PaddingBottom.lengthPercentage(vertical))
        } else if let horizontal {

            base
                .inline(style: W3C.CSS.PaddingRight.lengthPercentage(horizontal))
                .inline(style: W3C.CSS.PaddingLeft.lengthPercentage(horizontal))
        } else {
            base
        }
    }

    @discardableResult
    @inlinable
    @CSS_HTML_Rendering::CSS.Builder
    public func padding(
        top: W3C.CSS.LengthPercentage? = nil,
        horizontal: W3C.CSS.LengthPercentage? = nil,
        bottom: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {

        if let top, let horizontal, let bottom {
            base.inline(
                style: W3C.CSS.Padding.topHorizontalBottom(top, horizontal, bottom)
            )
        } else {

            base
                .inline(style: top.map { W3C.CSS.PaddingTop.lengthPercentage($0) })
                .inline(style: horizontal.map { W3C.CSS.PaddingRight.lengthPercentage($0) })
                .inline(style: bottom.map { W3C.CSS.PaddingBottom.lengthPercentage($0) })
                .inline(style: horizontal.map { W3C.CSS.PaddingLeft.lengthPercentage($0) })
        }
    }
}
