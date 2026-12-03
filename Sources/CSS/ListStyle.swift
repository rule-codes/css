public import CSS_HTML_Rendering
public import CSS_Standard
import HTML_Rendering

/// A list's markers. `reset` removes them and the indent a browser gives lists, which its default
/// style sheet sets as `padding-inline-start` (HTML, section 15.3.8), whichever way the text runs.
public enum ListStyle: Sendable {
    case reset
    case cssPropertyTypesListStyle(CSS_Standard::ListStyle)
}

extension HTML.CSS {
    @discardableResult
    @inlinable
    public func listStyle(
        _ listStyle: ListStyle
    ) -> HTML.CSS<HTML.Styled<HTML.Styled<Base, CSS_Standard::ListStyle>, PaddingInlineStart>> {
        switch listStyle {
        case .reset:
            self
                .listStyle(CSS_Standard::ListStyle.none)
                .paddingInlineStart(.zero)

        case .cssPropertyTypesListStyle(let cssListStyle):
            self
                .listStyle(cssListStyle)
                .inlineStyle(PaddingInlineStart?.none)
        }
    }
}
