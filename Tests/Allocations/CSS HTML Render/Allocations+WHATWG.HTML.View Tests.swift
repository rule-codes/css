#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS_HTML_Render
    import WHATWG_HTML_Render
    import Testing
    import W3C_CSS
    import WHATWG_HTML

    extension Allocations {
        @Test
        func `An inline style boxes the view it styles`() {
            Self.record("WHATWG.HTML.View.inlineStyle(_:_:)", expected: 1) {
                Benchmark.consume(
                    "a".inlineStyle(WHATWG.HTML.Style.Named.self, .inherit)
                        as WHATWG.HTML.Styled<String, WHATWG.HTML.Style.Global<WHATWG.HTML.Style.Named>>
                )
            }
        }
    }
#endif
