public import CSS_HTML_Rendering
import W3C_CSS
import HTML_Rendering

// The grouped helpers by flow-relative side (CSS Logical Properties Level 1): block is the
// direction lines stack in, inline the direction text runs in. In a horizontal left-to-right
// page, block start is the top and inline start the left; in right-to-left text, inline start
// is the right. Each side given is one declaration; a side not given is not declared.

extension WHATWG.HTML.CSS {

    /// `margin-block` and `margin-inline`: the same margin at both ends of each axis.
    @discardableResult
    @inlinable
    public func margin(
        block: W3C.CSS.LengthPercentage? = nil,
        inline: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.MarginBlock>, W3C.CSS.MarginInline>> {
        WHATWG.HTML.CSS<_>(base: base
            .inlineStyle(block.map { W3C.CSS.MarginBlock.uniform($0) })
            .inlineStyle(inline.map { W3C.CSS.MarginInline.single(.lengthPercentage($0)) })
        )
    }

    @discardableResult
    @inlinable
    public func margin(
        blockStart: W3C.CSS.LengthPercentage? = nil,
        blockEnd: W3C.CSS.LengthPercentage? = nil,
        inlineStart: W3C.CSS.LengthPercentage? = nil,
        inlineEnd: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.MarginBlockStart>, W3C.CSS.MarginBlockEnd>, W3C.CSS.MarginInlineStart>, W3C.CSS.MarginInlineEnd>> {
        WHATWG.HTML.CSS<_>(base: base
            .inlineStyle(blockStart.map { W3C.CSS.MarginBlockStart.lengthPercentage($0) })
            .inlineStyle(blockEnd.map { W3C.CSS.MarginBlockEnd.lengthPercentage($0) })
            .inlineStyle(inlineStart.map { W3C.CSS.MarginInlineStart.lengthPercentage($0) })
            .inlineStyle(inlineEnd.map { W3C.CSS.MarginInlineEnd.lengthPercentage($0) })
        )
    }

    /// `padding-block` and `padding-inline`: the same padding at both ends of each axis.
    @discardableResult
    @inlinable
    public func padding(
        block: W3C.CSS.LengthPercentage? = nil,
        inline: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingBlock>, W3C.CSS.PaddingInline>> {
        WHATWG.HTML.CSS<_>(base: base
            .inlineStyle(block.map { W3C.CSS.PaddingBlock.uniform($0) })
            .inlineStyle(inline.map { W3C.CSS.PaddingInline.uniform($0) })
        )
    }

    @discardableResult
    @inlinable
    public func padding(
        blockStart: W3C.CSS.LengthPercentage? = nil,
        blockEnd: W3C.CSS.LengthPercentage? = nil,
        inlineStart: W3C.CSS.LengthPercentage? = nil,
        inlineEnd: W3C.CSS.LengthPercentage? = nil
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.PaddingBlockStart>, W3C.CSS.PaddingBlockEnd>, W3C.CSS.PaddingInlineStart>, W3C.CSS.PaddingInlineEnd>> {
        WHATWG.HTML.CSS<_>(base: base
            .inlineStyle(blockStart.map { W3C.CSS.PaddingBlockStart.lengthPercentage($0) })
            .inlineStyle(blockEnd.map { W3C.CSS.PaddingBlockEnd.lengthPercentage($0) })
            .inlineStyle(inlineStart.map { W3C.CSS.PaddingInlineStart.lengthPercentage($0) })
            .inlineStyle(inlineEnd.map { W3C.CSS.PaddingInlineEnd.lengthPercentage($0) })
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
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.Position.Property>, W3C.CSS.InsetBlockStart>, W3C.CSS.InsetBlockEnd>, W3C.CSS.InsetInlineStart>, W3C.CSS.InsetInlineEnd>, W3C.CSS.ZIndex>> {
        WHATWG.HTML.CSS<_>(base: base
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
        inlineSize: W3C.CSS.InlineSize? = nil,
        blockSize: W3C.CSS.BlockSize? = nil,
        minInlineSize: W3C.CSS.MinInlineSize? = nil,
        minBlockSize: W3C.CSS.MinBlockSize? = nil,
        maxInlineSize: W3C.CSS.MaxInlineSize? = nil,
        maxBlockSize: W3C.CSS.MaxBlockSize? = nil
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.InlineSize>, W3C.CSS.BlockSize>, W3C.CSS.MinInlineSize>, W3C.CSS.MinBlockSize>, W3C.CSS.MaxInlineSize>, W3C.CSS.MaxBlockSize>> {
        WHATWG.HTML.CSS<_>(base: base
            .inlineStyle(inlineSize)
            .inlineStyle(blockSize)
            .inlineStyle(minInlineSize)
            .inlineStyle(minBlockSize)
            .inlineStyle(maxInlineSize)
            .inlineStyle(maxBlockSize)
        )
    }
}
