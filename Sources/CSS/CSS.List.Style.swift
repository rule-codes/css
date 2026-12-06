public import CSS_HTML_Rendering
import HTML_Render
import W3C_CSS
public import W3C_CSS_Box_Model
public import W3C_CSS_Lists
public import W3C_CSS_Values

extension CSS.List {
    /// A list's markers. `reset` removes them and the indent a browser gives lists, which its default
    /// style sheet sets as `padding-inline-start` (HTML, section 15.3.8), whichever way the text runs.
    public enum Style: Sendable {
        case reset
        case style(W3C.CSS.ListStyle)
    }
}

extension WHATWG.HTML.CSS {
    @discardableResult
    @inlinable
    public func listStyle(
        _ listStyle: CSS.List.Style
    ) -> WHATWG.HTML.CSS<WHATWG.HTML.Styled<WHATWG.HTML.Styled<Base, W3C.CSS.ListStyle>, W3C.CSS.PaddingInlineStart>> {
        switch listStyle {
        case .reset:
            self
                .listStyle(W3C.CSS.ListStyle.none)
                .paddingInlineStart(.zero)

        case .style(let cssListStyle):
            self
                .listStyle(cssListStyle)
                .inlineStyle(W3C.CSS.PaddingInlineStart?.none)
        }
    }
}
