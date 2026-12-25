#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import CSS_Theming
    import Testing

    extension Allocations {
        static let written = CSS.Theme.current.stylesheet

        @Test
        func `A theme sheet holds a text for each variable, rule and declaration`() {
            // CEILING: the 15 translucent names, each longer than a string holds without the heap, and the lists of colours and names.
            Self.record("CSS.Theme.Stylesheet.variables", expected: 20) {
                Benchmark.consume(Self.written.variables)
            }
            // CEILING: the value of each variable and the name, selector and declarations of each rule the sheet holds.
            Self.record("CSS.Theme.Stylesheet.sheet", expected: 493) {
                Benchmark.consume(Self.written.sheet)
            }
            // CEILING: the sheet and the text that is written from it.
            Self.record("CSS.Theme.Stylesheet.description", expected: 768) {
                Benchmark.consume(Self.written.description)
            }
        }
    }
#endif
