public import W3C_CSS
public import W3C_CSS_Animations
public import W3C_CSS_Cascade
public import W3C_CSS_Fonts
public import W3C_CSS_Syntax

extension W3C.CSS.Stylesheet {
    @resultBuilder
    @frozen public enum Builder {
        public static func buildExpression(_ rule: W3C.CSS.Rule) -> [W3C.CSS.Rule] { [rule] }

        public static func buildExpression(_ rules: [W3C.CSS.Rule]) -> [W3C.CSS.Rule] { rules }

        public static func buildExpression(_ sheet: W3C.CSS.Stylesheet) -> [W3C.CSS.Rule] { sheet.rules }

        public static func buildExpression<Rule: W3C.CSS.DescriptorRule>(_ rule: Rule) -> [W3C.CSS.Rule] {
            [rule.rule]
        }

        public static func buildExpression(_ rule: W3C.CSS.CharSet) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C.CSS.Import) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C.CSS.Namespace) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C.CSS.Layer) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C.CSS.Keyframes) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C.CSS.FontFeatureValues) -> [W3C.CSS.Rule] {
            [rule.rule]
        }

        public static func buildBlock(_ parts: [W3C.CSS.Rule]...) -> [W3C.CSS.Rule] { parts.flatMap { $0 } }

        public static func buildOptional(_ part: [W3C.CSS.Rule]?) -> [W3C.CSS.Rule] { part ?? [] }

        public static func buildEither(first part: [W3C.CSS.Rule]) -> [W3C.CSS.Rule] { part }

        public static func buildEither(second part: [W3C.CSS.Rule]) -> [W3C.CSS.Rule] { part }

        public static func buildArray(_ parts: [[W3C.CSS.Rule]]) -> [W3C.CSS.Rule] { parts.flatMap { $0 } }
    }
}

extension W3C.CSS.Stylesheet {
    public init(@Builder _ rules: () -> [W3C.CSS.Rule]) {
        let rules = rules()
        let lastImport = rules.lastIndex(where: { Self.atRule($0, named: "import") })
        func rank(_ index: Int) -> Int {
            let rule = rules[index]
            if Self.atRule(rule, named: "charset") { return 0 }
            if Self.atRule(rule, named: "import") { return 1 }
            if let lastImport, index < lastImport, Self.atRule(rule, named: "layer") { return 1 }
            if Self.atRule(rule, named: "namespace") { return 2 }
            return 3
        }
        guard rules.indices.dropFirst().contains(where: { rank($0 - 1) > rank($0) }) else {
            self.init(rules)
            return
        }
        let ordered = rules.indices.sorted { (rank($0), $0) < (rank($1), $1) }
        self.init(ordered.map { rules[$0] })
    }

    static func atRule(_ rule: W3C.CSS.Rule, named name: String) -> Bool {
        guard case .at(let at) = rule else { return false }
        return at.name == name && at.block == nil
    }
}
