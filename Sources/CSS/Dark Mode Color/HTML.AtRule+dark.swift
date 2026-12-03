public import CSS_Standard
public import HTML_Rendering
public import HTML_Rendering_Core

extension HTML.AtRule {
    /// The at-rule under which a dark value holds: the enclosing media query list with
    /// `(prefers-color-scheme: dark)` added to each of its queries (Media Queries Level 4, section 2.2).
    ///
    /// The enclosing query comes first, because a media type must lead its query: `print and (…)` is a
    /// query, `(…) and print` is not. A condition that holds `or` or starts with `not` is put in
    /// parentheses first, because a condition cannot mix `and` with them. An enclosing at-rule that is
    /// not `@media` cannot hold a media condition, so the dark value then goes under the dark query alone.
    public static func darkScheme(within enclosing: HTML.AtRule?) -> HTML.AtRule {
        let dark = "(prefers-color-scheme: dark)"
        let head = "@media "
        guard let enclosing, enclosing.rawValue.hasPrefix(head) else {
            return HTML.AtRule(rawValue: head + dark)
        }
        let queries = topLevel(enclosing.rawValue.dropFirst(head.count), separator: ",").map { part in
            let query = part.drop(while: { $0 == " " })
            let isNegated = query.hasPrefix("not (")
            let isOred = query.hasPrefix("(") && topLevel(query, separator: " or ").count > 1
            return (isNegated || isOred ? "(" + query + ")" : String(query)) + " and " + dark
        }
        return HTML.AtRule(rawValue: head + queries.joined(separator: ", "))
    }

    /// The parts of `text` between occurrences of `separator` outside parentheses.
    private static func topLevel(_ text: Substring, separator: String) -> [Substring] {
        var parts: [Substring] = []
        var depth = 0
        var start = text.startIndex
        var index = text.startIndex
        while index < text.endIndex {
            if depth == 0, text[index...].hasPrefix(separator) {
                parts.append(text[start..<index])
                index = text.index(index, offsetBy: separator.count)
                start = index
                continue
            }
            if text[index] == "(" { depth += 1 }
            if text[index] == ")" { depth -= 1 }
            index = text.index(after: index)
        }
        parts.append(text[start...])
        return parts
    }
}

extension HTML.View {
    /// The light value under the rule context in effect, and the dark value under that context joined
    /// with `(prefers-color-scheme: dark)`. Where the two values are equal, only the light value is declared.
    @inlinable
    @HTML.Builder
    public func inlineStyle<P: W3C_CSS_Shared.Property>(light: P, dark: P) -> some HTML.View {
        if light == dark {
            self.inlineStyle(light)
        } else {
            let context = HTML.Style.Rule.Context.current
            HTML.Styled(
                HTML.Styled(
                    self,
                    light,
                    atRule: context.atRule,
                    selector: context.selector,
                    pseudo: context.pseudo
                ),
                dark,
                atRule: HTML.AtRule.darkScheme(within: context.atRule),
                selector: context.selector,
                pseudo: context.pseudo
            )
        }
    }
}
