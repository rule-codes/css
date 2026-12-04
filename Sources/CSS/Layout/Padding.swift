public import CSS_HTML_Rendering
import W3C_CSS
import HTML_Rendering

extension W3C.CSS.Padding {
    public typealias Variant = Side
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
                base.inlineStyle(
                    W3C.CSS.Padding.all(top)
                )
            }

            else if top == bottom && right == left {
                base.inlineStyle(
                    W3C.CSS.Padding.verticalHorizontal(top, right)
                )
            }

            else {
                base.inlineStyle(
                    W3C.CSS.Padding.sides(top, right, bottom, left)
                )
            }
        }

        else {
            base
                .inlineStyle(top.map { W3C.CSS.PaddingTop.lengthPercentage($0) })
                .inlineStyle(right.map { W3C.CSS.PaddingRight.lengthPercentage($0) })
                .inlineStyle(bottom.map { W3C.CSS.PaddingBottom.lengthPercentage($0) })
                .inlineStyle(left.map { W3C.CSS.PaddingLeft.lengthPercentage($0) })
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
            base.inlineStyle(
                W3C.CSS.Padding.verticalHorizontal(vertical, horizontal)
            )
        } else if let vertical {

            base
                .inlineStyle(W3C.CSS.PaddingTop.lengthPercentage(vertical))
                .inlineStyle(W3C.CSS.PaddingBottom.lengthPercentage(vertical))
        } else if let horizontal {

            base
                .inlineStyle(W3C.CSS.PaddingRight.lengthPercentage(horizontal))
                .inlineStyle(W3C.CSS.PaddingLeft.lengthPercentage(horizontal))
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
            base.inlineStyle(
                W3C.CSS.Padding.topHorizontalBottom(top, horizontal, bottom)
            )
        } else {

            base
                .inlineStyle(top.map { W3C.CSS.PaddingTop.lengthPercentage($0) })
                .inlineStyle(horizontal.map { W3C.CSS.PaddingRight.lengthPercentage($0) })
                .inlineStyle(bottom.map { W3C.CSS.PaddingBottom.lengthPercentage($0) })
                .inlineStyle(horizontal.map { W3C.CSS.PaddingLeft.lengthPercentage($0) })
        }
    }
}
