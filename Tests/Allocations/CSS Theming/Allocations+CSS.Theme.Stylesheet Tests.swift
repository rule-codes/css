#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import CSS_Theming
    import Testing

    extension Allocations {
        static let variables: [(name: String, color: CSS.Color)] = [(name: "a", color: .gray100)]

        @Test
        func `Theme Stylesheet override builds its rules by hand`() {
            Self.record("CSS.Theme.Stylesheet.override(_:)", expected: 13) {
                Benchmark.consume(CSS.Theme.Stylesheet.override(Self.variables))
            }
        }
    }
#endif
