public import CSS_HTML_Rendering
import W3C_CSS
import HTML_Rendering
public import W3C_CSS_Values

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    @CSS_HTML_Rendering::CSS.Builder
    public func text(
        align: TextAlign? = nil,
        decoration: TextDecoration? = nil,
        transform: TextTransform? = nil,
        overflow: TextOverflow? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        base
            .inlineStyle(align)
            .inlineStyle(decoration)
            .inlineStyle(transform)
            .inlineStyle(overflow)
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func color(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS_Color.Color>> {
        inlineStyle(W3C_CSS_Color.Color.color(darkModeColor.value))
    }

    @discardableResult
    public func color(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS_Color.Color>> {
        color(DarkModeColor(light: light, dark: dark))
    }

    @discardableResult
    public func backgroundColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS_Backgrounds.BackgroundColor>> {
        inlineStyle(W3C_CSS_Backgrounds.BackgroundColor.color(darkModeColor.value))
    }

    @discardableResult
    public func backgroundColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS_Backgrounds.BackgroundColor>> {
        backgroundColor(DarkModeColor(light: light, dark: dark))
    }

    @discardableResult
    public func border(
        width: W3C_CSS_Backgrounds.BorderWidth,
        style: W3C_CSS_Values::LineStyle,
        color: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS_Backgrounds.Border>> {
        inlineStyle(W3C_CSS_Backgrounds.Border(width: width, style: style, color: color.value))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func accentColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::AccentColor>> {
        inlineStyle(W3C_CSS::AccentColor.color(darkModeColor.value))
    }

    @discardableResult
    public func accentColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::AccentColor>> {
        accentColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderBlockColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderBlockColor>> {
        inlineStyle(W3C_CSS::BorderBlockColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderBlockColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderBlockColor>> {
        borderBlockColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderBlockEndColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderBlockEndColor>> {
        inlineStyle(W3C_CSS::BorderBlockEndColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderBlockEndColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderBlockEndColor>> {
        borderBlockEndColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderBlockStartColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderBlockStartColor>> {
        inlineStyle(W3C_CSS::BorderBlockStartColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderBlockStartColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderBlockStartColor>> {
        borderBlockStartColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderBottomColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderBottomColor>> {
        inlineStyle(W3C_CSS::BorderBottomColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderBottomColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderBottomColor>> {
        borderBottomColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderColor>> {
        inlineStyle(W3C_CSS::BorderColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderColor>> {
        borderColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderInlineColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderInlineColor>> {
        inlineStyle(W3C_CSS::BorderInlineColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderInlineColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderInlineColor>> {
        borderInlineColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderInlineEndColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderInlineEndColor>> {
        inlineStyle(W3C_CSS::BorderInlineEndColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderInlineEndColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderInlineEndColor>> {
        borderInlineEndColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderInlineStartColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderInlineStartColor>> {
        inlineStyle(W3C_CSS::BorderInlineStartColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderInlineStartColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderInlineStartColor>> {
        borderInlineStartColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderLeftColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderLeftColor>> {
        inlineStyle(W3C_CSS::BorderLeftColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderLeftColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderLeftColor>> {
        borderLeftColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderRightColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderRightColor>> {
        inlineStyle(W3C_CSS::BorderRightColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderRightColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderRightColor>> {
        borderRightColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func borderTopColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderTopColor>> {
        inlineStyle(W3C_CSS::BorderTopColor.color(darkModeColor.value))
    }

    @discardableResult
    public func borderTopColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::BorderTopColor>> {
        borderTopColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func caretColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::CaretColor>> {
        inlineStyle(W3C_CSS::CaretColor.color(darkModeColor.value))
    }

    @discardableResult
    public func caretColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::CaretColor>> {
        caretColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func columnRuleColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::ColumnRuleColor>> {
        inlineStyle(W3C_CSS::ColumnRuleColor.color(darkModeColor.value))
    }

    @discardableResult
    public func columnRuleColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::ColumnRuleColor>> {
        columnRuleColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func fill(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::Fill>> {
        inlineStyle(W3C_CSS::Fill.color(darkModeColor.value))
    }

    @discardableResult
    public func fill(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::Fill>> {
        fill(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func floodColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::FloodColor>> {
        inlineStyle(W3C_CSS::FloodColor.color(darkModeColor.value))
    }

    @discardableResult
    public func floodColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::FloodColor>> {
        floodColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func lightingColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::LightingColor>> {
        inlineStyle(W3C_CSS::LightingColor.color(darkModeColor.value))
    }

    @discardableResult
    public func lightingColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::LightingColor>> {
        lightingColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func outlineColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::OutlineColor>> {
        inlineStyle(W3C_CSS::OutlineColor.color(darkModeColor.value))
    }

    @discardableResult
    public func outlineColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::OutlineColor>> {
        outlineColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func stopColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::StopColor>> {
        inlineStyle(W3C_CSS::StopColor.color(darkModeColor.value))
    }

    @discardableResult
    public func stopColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::StopColor>> {
        stopColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func stroke(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::Stroke>> {
        inlineStyle(W3C_CSS::Stroke.color(darkModeColor.value))
    }

    @discardableResult
    public func stroke(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::Stroke>> {
        stroke(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func textDecorationColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::TextDecorationColor>> {
        inlineStyle(W3C_CSS::TextDecorationColor.color(darkModeColor.value))
    }

    @discardableResult
    public func textDecorationColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::TextDecorationColor>> {
        textDecorationColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @discardableResult
    public func textEmphasisColor(
        _ darkModeColor: DarkModeColor
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::TextEmphasisColor>> {
        inlineStyle(W3C_CSS::TextEmphasisColor.color(darkModeColor.value))
    }

    @discardableResult
    public func textEmphasisColor(
        light: W3C_CSS_Values::Color,
        dark: W3C_CSS_Values::Color
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<Base, W3C_CSS::TextEmphasisColor>> {
        textEmphasisColor(DarkModeColor(light: light, dark: dark))
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    public func frame(
        width: W3C_CSS::Width? = nil,
        height: W3C_CSS::Height? = nil,
        minWidth: MinWidth? = nil,
        minHeight: MinHeight? = nil,
        maxWidth: MaxWidth? = nil,
        maxHeight: MaxHeight? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base)

        if let width {
            result = WHATWG.HTML.AnyView(result.inlineStyle(width))
        }
        if let height {
            result = WHATWG.HTML.AnyView(result.inlineStyle(height))
        }
        if let minWidth {
            result = WHATWG.HTML.AnyView(result.inlineStyle(minWidth))
        }
        if let minHeight {
            result = WHATWG.HTML.AnyView(result.inlineStyle(minHeight))
        }
        if let maxWidth {
            result = WHATWG.HTML.AnyView(result.inlineStyle(maxWidth))
        }
        if let maxHeight {
            result = WHATWG.HTML.AnyView(result.inlineStyle(maxHeight))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }
}

extension WHATWG.HTML.CSS {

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
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base.inlineStyle(Display.grid))

        if let columns {
            result = WHATWG.HTML.AnyView(result.inlineStyle(columns))
        }
        if let rows {
            result = WHATWG.HTML.AnyView(result.inlineStyle(rows))
        }
        if let gap {
            result = WHATWG.HTML.AnyView(result.inlineStyle(gap))
        }
        if let rowGap {
            result = WHATWG.HTML.AnyView(result.inlineStyle(rowGap))
        }
        if let columnGap {
            result = WHATWG.HTML.AnyView(result.inlineStyle(columnGap))
        }
        if let justifyItems {
            result = WHATWG.HTML.AnyView(result.inlineStyle(justifyItems))
        }
        if let alignItems {
            result = WHATWG.HTML.AnyView(result.inlineStyle(alignItems))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }
}

extension WHATWG.HTML.CSS {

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
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base)

        if let column {
            result = WHATWG.HTML.AnyView(result.inlineStyle(column))
        }
        if let row {
            result = WHATWG.HTML.AnyView(result.inlineStyle(row))
        }
        if let columnStart {
            result = WHATWG.HTML.AnyView(result.inlineStyle(columnStart))
        }
        if let columnEnd {
            result = WHATWG.HTML.AnyView(result.inlineStyle(columnEnd))
        }
        if let rowStart {
            result = WHATWG.HTML.AnyView(result.inlineStyle(rowStart))
        }
        if let rowEnd {
            result = WHATWG.HTML.AnyView(result.inlineStyle(rowEnd))
        }
        if let justifySelf {
            result = WHATWG.HTML.AnyView(result.inlineStyle(justifySelf))
        }
        if let alignSelf {
            result = WHATWG.HTML.AnyView(result.inlineStyle(alignSelf))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }
}

extension WHATWG.HTML.CSS {

    @inlinable
    @discardableResult
    public func positioned(
        _ position: W3C_CSS_Positioning.Position,
        top: Top? = nil,
        right: Right? = nil,
        bottom: Bottom? = nil,
        left: Left? = nil,
        zIndex: ZIndex? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base.inlineStyle(position))

        if let top {
            result = WHATWG.HTML.AnyView(result.inlineStyle(top))
        }
        if let right {
            result = WHATWG.HTML.AnyView(result.inlineStyle(right))
        }
        if let bottom {
            result = WHATWG.HTML.AnyView(result.inlineStyle(bottom))
        }
        if let left {
            result = WHATWG.HTML.AnyView(result.inlineStyle(left))
        }
        if let zIndex {
            result = WHATWG.HTML.AnyView(result.inlineStyle(zIndex))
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
        padding: Padding? = nil,
        margin: Margin? = nil
    ) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
        var result = WHATWG.HTML.AnyView(base)

        if let padding {
            result = WHATWG.HTML.AnyView(result.inlineStyle(padding))
        }
        if let margin {
            result = WHATWG.HTML.AnyView(result.inlineStyle(margin))
        }

        return WHATWG.HTML.CSS<WHATWG.HTML.AnyView>(base: result)
    }
}

extension WHATWG.HTML.CSS {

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
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<
                    WHATWG.HTML.Styled<
                        WHATWG.HTML.Styled<
                            WHATWG.HTML.Styled<
                                WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, Display>, FlexDirection>, FlexWrap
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
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, FlexGrow>, FlexShrink>, FlexBasis>> {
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
        _ value: W3C_CSS_Positioning.Position,
        top: Top? = nil,
        right: Right? = nil,
        bottom: Bottom? = nil,
        left: Left? = nil
    )
        -> WHATWG.HTML.CSS<
            WHATWG.HTML.Styled<
                WHATWG.HTML.Styled<
                    WHATWG.HTML.Styled<
                        WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C_CSS_Positioning.Position>, Top>, Left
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
