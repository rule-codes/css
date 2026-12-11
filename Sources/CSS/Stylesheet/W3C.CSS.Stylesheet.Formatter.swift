public import W3C_CSS
import W3C_CSS_Selectors
public import W3C_CSS_Syntax

extension W3C.CSS.Stylesheet {
    @frozen public struct Formatter: Sendable, Hashable {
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

    static func block(_ declarations: [W3C.CSS.Declaration], _ rules: [W3C.CSS.Rule] = []) -> String {
        let separator = declarations.isEmpty || rules.isEmpty ? "" : ";"
        return "{" + declarations.map(\.description).joined(separator: ";") + separator
            + rules.map(minified).joined() + "}"
    }

    static func tight(_ selector: W3C.CSS.Selector) -> String {
        selector.tail.reduce(into: selector.head.description) {
            $0 += $1.combinator.description + $1.compound.description
        }
    }
}
