public import CSS_HTML_Rendering
import CSS_Standard
import HTML_Rendering

// The grouped helpers by flow-relative side (CSS Logical Properties Level 1): block is the
// direction lines stack in, inline the direction text runs in. In a horizontal left-to-right
// page, block start is the top and inline start the left; in right-to-left text, inline start
// is the right. Each side given is one declaration; a side not given is not declared.

extension HTML.CSS {

    /// `margin-block` and `margin-inline`: the same margin at both ends of each axis.
    @discardableResult
    @inlinable
    public func margin(
        block: LengthPercentage? = nil,
        inline: LengthPercentage? = nil
    ) -> HTML.CSS<HTML.Styled<HTML.Styled<Base, MarginBlock>, MarginInline>> {
        HTML.CSS<_>(base: base
            .inlineStyle(block.map { MarginBlock.uniform($0) })
            .inlineStyle(inline.map { MarginInline.single(.lengthPercentage($0)) })
        )
    }

    @discardableResult
    @inlinable
    public func margin(
        blockStart: LengthPercentage? = nil,
        blockEnd: LengthPercentage? = nil,
        inlineStart: LengthPercentage? = nil,
        inlineEnd: LengthPercentage? = nil
    ) -> HTML.CSS<HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<Base, MarginBlockStart>, MarginBlockEnd>, MarginInlineStart>, MarginInlineEnd>> {
        HTML.CSS<_>(base: base
            .inlineStyle(blockStart.map { MarginBlockStart.lengthPercentage($0) })
            .inlineStyle(blockEnd.map { MarginBlockEnd.lengthPercentage($0) })
            .inlineStyle(inlineStart.map { MarginInlineStart.lengthPercentage($0) })
            .inlineStyle(inlineEnd.map { MarginInlineEnd.lengthPercentage($0) })
        )
    }

    /// `padding-block` and `padding-inline`: the same padding at both ends of each axis.
    @discardableResult
    @inlinable
    public func padding(
        block: LengthPercentage? = nil,
        inline: LengthPercentage? = nil
    ) -> HTML.CSS<HTML.Styled<HTML.Styled<Base, PaddingBlock>, PaddingInline>> {
        HTML.CSS<_>(base: base
            .inlineStyle(block.map { PaddingBlock.uniform($0) })
            .inlineStyle(inline.map { PaddingInline.uniform($0) })
        )
    }

    @discardableResult
    @inlinable
    public func padding(
        blockStart: LengthPercentage? = nil,
        blockEnd: LengthPercentage? = nil,
        inlineStart: LengthPercentage? = nil,
        inlineEnd: LengthPercentage? = nil
    ) -> HTML.CSS<HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<Base, PaddingBlockStart>, PaddingBlockEnd>, PaddingInlineStart>, PaddingInlineEnd>> {
        HTML.CSS<_>(base: base
            .inlineStyle(blockStart.map { PaddingBlockStart.lengthPercentage($0) })
            .inlineStyle(blockEnd.map { PaddingBlockEnd.lengthPercentage($0) })
            .inlineStyle(inlineStart.map { PaddingInlineStart.lengthPercentage($0) })
            .inlineStyle(inlineEnd.map { PaddingInlineEnd.lengthPercentage($0) })
        )
    }
}

extension HTML.CSS {

    /// The position, and the insets from the flow-relative sides of the containing block.
    @discardableResult
    @inlinable
    public func positioned(
        _ position: W3C_CSS_Positioning.Position,
        insetBlockStart: InsetBlockStart? = nil,
        insetBlockEnd: InsetBlockEnd? = nil,
        insetInlineStart: InsetInlineStart? = nil,
        insetInlineEnd: InsetInlineEnd? = nil,
        zIndex: ZIndex? = nil
    ) -> HTML.CSS<HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<Base, W3C_CSS_Positioning.Position>, InsetBlockStart>, InsetBlockEnd>, InsetInlineStart>, InsetInlineEnd>, ZIndex>> {
        HTML.CSS<_>(base: base
            .inlineStyle(position)
            .inlineStyle(insetBlockStart)
            .inlineStyle(insetBlockEnd)
            .inlineStyle(insetInlineStart)
            .inlineStyle(insetInlineEnd)
            .inlineStyle(zIndex)
        )
    }

    /// The size along each axis, and its bounds.
    @discardableResult
    @inlinable
    public func frame(
        inlineSize: InlineSize? = nil,
        blockSize: BlockSize? = nil,
        minInlineSize: MinInlineSize? = nil,
        minBlockSize: MinBlockSize? = nil,
        maxInlineSize: MaxInlineSize? = nil,
        maxBlockSize: MaxBlockSize? = nil
    ) -> HTML.CSS<HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<HTML.Styled<Base, InlineSize>, BlockSize>, MinInlineSize>, MinBlockSize>, MaxInlineSize>, MaxBlockSize>> {
        HTML.CSS<_>(base: base
            .inlineStyle(inlineSize)
            .inlineStyle(blockSize)
            .inlineStyle(minInlineSize)
            .inlineStyle(minBlockSize)
            .inlineStyle(maxInlineSize)
            .inlineStyle(maxBlockSize)
        )
    }
}
