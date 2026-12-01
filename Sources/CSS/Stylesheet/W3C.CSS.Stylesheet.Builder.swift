public import CSS_Standard

extension W3C.CSS.Stylesheet {
    /// Collects rules in the order they are written.
    @resultBuilder
    public enum Builder {
        public static func buildExpression(_ rule: W3C.CSS.Rule) -> [W3C.CSS.Rule] { [rule] }

        public static func buildExpression(_ rules: [W3C.CSS.Rule]) -> [W3C.CSS.Rule] { rules }

        public static func buildExpression(_ sheet: W3C.CSS.Stylesheet) -> [W3C.CSS.Rule] { sheet.rules }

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
