public import W3C_CSS
public import W3C_CSS_Animations
public import W3C_CSS_Cascade
public import W3C_CSS_Fonts
public import W3C_CSS_Syntax

extension W3C.CSS.Stylesheet {
    /// Collects rules in the order they are written.
    ///
    /// Besides rules and style sheets it takes the typed at-rules a style sheet holds: `@charset`, `@import`,
    /// `@namespace`, a `@layer` statement, `@keyframes`, `@font-feature-values`, and every rule whose
    /// block holds descriptors, such as `@font-face`, `@property`, `@page` and `@counter-style`.
    @resultBuilder
    public enum Builder {
        public static func buildExpression(_ rule: W3C.CSS.Rule) -> [W3C.CSS.Rule] { [rule] }

        public static func buildExpression(_ rules: [W3C.CSS.Rule]) -> [W3C.CSS.Rule] { rules }

        public static func buildExpression(_ sheet: W3C.CSS.Stylesheet) -> [W3C.CSS.Rule] { sheet.rules }

        public static func buildExpression<Rule: W3C.CSS.DescriptorRule>(_ rule: Rule) -> [W3C.CSS.Rule] {
            [rule.rule]
        }

        public static func buildExpression(_ rule: W3C.CSS.CharSet) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C.CSS.Import) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C.CSS.Namespace) -> [W3C.CSS.Rule] { [rule.rule] }

        /// The statement that declares the order of layers: `@layer a, b;`.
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
    /// A style sheet of the rules written, with the rules CSS reads only at the top moved there.
    ///
    /// CSS ignores `@charset` anywhere but first, `@import` after any rule other than `@charset` and
    /// `@layer` statements, and `@namespace` after any rule other than those and `@import` (CSS
    /// Cascading Level 5, section 2; CSS Namespaces, section 3). So the sheet starts with `@charset`,
    /// then the `@layer` statements written before the last `@import` and the `@import` rules, in
    /// the order written, then `@namespace`, then the other rules in the order written.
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
        let ordered = rules.indices.sorted { (rank($0), $0) < (rank($1), $1) }
        self.init(ordered.map { rules[$0] })
    }

    /// Whether the rule is an at-rule of that name without a block: a statement.
    static func atRule(_ rule: W3C.CSS.Rule, named name: String) -> Bool {
        guard case .at(let at) = rule else { return false }
        return at.name == name && at.block == nil
    }
}
