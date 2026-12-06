public import W3C_CSS
import W3C_CSS_Selectors
public import W3C_CSS_Syntax

extension W3C.CSS.Stylesheet {
    /// Writes a style sheet as text. `description` is the form for reading; which form a page is
    /// sent is a choice, so it is made here and not in the standard's package.
    ///
    /// `Formatter()` writes the shortest text: no line breaks, no space around braces, commas or
    /// semicolons, and no semicolon after a block's last declaration. `Formatter.readable` writes
    /// as CSSOM serializes the sheet: one rule a line, nested rules indented.
    public struct Formatter: Sendable, Hashable {
        let minifies: Bool

        public init() {
            self.minifies = true
        }

        init(minifies: Bool) {
            self.minifies = minifies
        }
    }
}

extension W3C.CSS.Stylesheet.Formatter {
    /// As CSSOM serializes the sheet: one rule a line, nested rules indented.
    public static let readable = Self(minifies: false)

    public func callAsFunction(_ sheet: W3C.CSS.Stylesheet) -> String {
        minifies ? sheet.rules.map(Self.minified).joined() : sheet.description
    }

    public func callAsFunction(_ rule: W3C.CSS.Rule) -> String {
        minifies ? Self.minified(rule) : rule.description
    }

    static func minified(_ rule: W3C.CSS.Rule) -> String {
        switch rule {
        case .style(let rule):
            rule.selectors.selectors.map(tight).joined(separator: ",") + block(rule.declarations, rule.rules)

        case .qualified(let rule):
            rule.prelude + block(rule.declarations)

        case .at(let rule):
            "@" + rule.name + (rule.prelude.isEmpty ? "" : " " + rule.prelude) + body(rule.block)
        }
    }

    static func body(_ block: W3C.CSS.Rule.At.Block?) -> String {
        switch block {
        case nil: ";"
        case .rules(let rules): "{" + rules.map(minified).joined() + "}"
        case .declarations(let declarations): Self.block(declarations)
        }
    }

    /// Declarations separated by semicolons, then nested rules; a semicolon ends the last
    /// declaration only where a nested rule follows it.
    static func block(_ declarations: [W3C.CSS.Declaration], _ rules: [W3C.CSS.Rule] = []) -> String {
        let separator = declarations.isEmpty || rules.isEmpty ? "" : ";"
        return "{" + declarations.map(\.description).joined(separator: ";") + separator
            + rules.map(minified).joined() + "}"
    }

    /// A selector with nothing around its combinators: `a>b`, and one space for a descendant.
    static func tight(_ selector: W3C.CSS.Selector) -> String {
        selector.tail.reduce(into: selector.head.description) {
            $0 += $1.combinator.description + $1.compound.description
        }
    }
}
