public import CSS_Standard

extension W3C.CSS.Stylesheet {
    /// Collects rules in the order they are written.
    ///
    /// Besides rules and style sheets it takes the typed at-rules a style sheet holds: `@import`,
    /// `@namespace`, a `@layer` statement, `@keyframes`, `@font-feature-values`, and every rule whose
    /// block holds descriptors, such as `@font-face`, `@property`, `@page` and `@counter-style`.
    @resultBuilder
    public enum Builder {
        public static func buildExpression(_ rule: W3C.CSS.Rule) -> [W3C.CSS.Rule] { [rule] }

        public static func buildExpression(_ rules: [W3C.CSS.Rule]) -> [W3C.CSS.Rule] { rules }

        public static func buildExpression(_ sheet: W3C.CSS.Stylesheet) -> [W3C.CSS.Rule] { sheet.rules }

        public static func buildExpression<Rule: W3C_CSS_Syntax.DescriptorRule>(_ rule: Rule) -> [W3C.CSS.Rule] {
            [rule.rule]
        }

        public static func buildExpression(_ rule: W3C_CSS_Syntax.Import) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C_CSS_Syntax.Namespace) -> [W3C.CSS.Rule] { [rule.rule] }

        /// The statement that declares the order of layers: `@layer a, b;`.
        public static func buildExpression(_ rule: W3C_CSS_Cascade.Layer) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C_CSS_Animations.Keyframes) -> [W3C.CSS.Rule] { [rule.rule] }

        public static func buildExpression(_ rule: W3C_CSS_Fonts.FontFeatureValues) -> [W3C.CSS.Rule] {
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
        self.init(rules())
    }
}
