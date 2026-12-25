#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import Testing
    import W3C_CSS
    import W3C_CSS_Color
    import W3C_CSS_Cascade
    import W3C_CSS_Containment
    import W3C_CSS_Media_Queries
    import W3C_CSS_Selectors
    import W3C_CSS_Values

    extension Allocations {
        static let empty: [W3C.CSS.Rule] = []
        static let identifier: W3C.CSSOM.CustomIdent = W3C.CSSOM.CustomIdent("a")

        @Test
        func `A rule that holds other rules boxes what it holds`() {
            // CEILING: the boxed value of the at-rule that the rule is.
            Self.record("W3C.CSS.Rule.keyframes(_:_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.Rule.keyframes(Self.identifier, { Self.empty }))
            }
            Self.record("W3C.CSS.Rule.media(_:_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.Rule.media(.all, { Self.empty }))
            }
            Self.record("W3C.CSS.Rule.supports(_:_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.Rule.supports(.init(.selector(.universal)), { Self.empty }))
            }
            Self.record("W3C.CSS.Rule.container(_:_:)", expected: 2) {
                Benchmark.consume(W3C.CSS.Rule.container(.init("a", .size(.width, .equalTo(.auto))), { Self.empty }))
            }
            Self.record("W3C.CSS.Rule.layer(_:_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.Rule.layer(.anonymous, { Self.empty }))
            }
            Self.record("W3C.CSS.Rule.scope(_:_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.Rule.scope(.inline, { Self.empty }))
            }
            Self.record("W3C.CSS.Rule.startingStyle(_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.Rule.startingStyle({ Self.empty }))
            }
        }

        @Test
        func `An import in a sheet is boxed in its rule and listed`() {
            // CEILING: the boxed at-rule and the list of one rule.
            Self.record("W3C.CSS.Stylesheet.Builder.buildExpression(_: W3C.CSS.Import)", expected: 2) {
                Benchmark.consume(W3C.CSS.Stylesheet.Builder.buildExpression(W3C.CSS.Import(url: "a")))
            }
        }

        @Test
        func `A sheet lists its rules`() {
            let rules: [W3C.CSS.Rule] = [.style(.universal, [])]
            // CEILING: the storage of the sheet that holds the rules.
            Self.record("W3C.CSS.Stylesheet.init(_:)", expected: 1) {
                Benchmark.consume(W3C.CSS.Stylesheet({ rules }))
            }
        }

        @Test
        func `A colour of two schemes is one boxed pair`() {
            let pair = CSS.Color(light: .named(.black), dark: .named(.white))
            // CEILING: the boxed pair of W3C CSS.
            Self.record("CSS.Color.value", expected: 1) {
                Benchmark.consume(pair.value)
            }
            // CEILING: the boxed pair and the text that is written from it.
            Self.record("CSS.Color.description", expected: 3) {
                Benchmark.consume(pair.description)
            }
        }
    }
#endif
