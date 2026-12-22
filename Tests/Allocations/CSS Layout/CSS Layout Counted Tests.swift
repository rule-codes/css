#if Layout
    #if (os(macOS) || os(Linux)) && !DEBUG
        import Benchmark
        import CSS
        import CSS_Layout
        import CSS_HTML_Render
        import WHATWG_HTML_Render
        import Layout
        import Testing
        import W3C_CSS
        import W3C_CSS_Values

        extension Allocations {
            @Test
            func `Stack and grid layouts`() {
                let stack = CSS.Layout.horizontal { WHATWG.HTML.Text("a") }
                let grid = CSS.Layout.grid(columns: .count(3)) { WHATWG.HTML.Text("a") }
                Self.record("CSS.Layout.vertical(alignment:spacing:content:)", expected: 0) {
                    Benchmark.consume(CSS.Layout.vertical(alignment: .center) { WHATWG.HTML.Text("a") })
                }
                Self.record("CSS.Layout.horizontal(alignment:spacing:content:)", expected: 0) {
                    Benchmark.consume(CSS.Layout.horizontal(spacing: 0) { WHATWG.HTML.Text("a") })
                }
                Self.record("CSS.Layout.grid(columns:spacing:content:)", expected: 0) {
                    Benchmark.consume(CSS.Layout.grid(columns: .count(2)) { WHATWG.HTML.Text("a") })
                }
                Self.record("CSS.Layout.Stack.init(_:)", expected: 0) {
                    Benchmark.consume(CSS.Layout.Stack(stack.layout))
                }
                Self.record("CSS.Layout.Grid.init(_:)", expected: 0) {
                    Benchmark.consume(CSS.Layout.Grid(grid.layout))
                }
                Self.record("CSS.Layout.Stack.body", expected: 17) { Benchmark.consume(stack.body) }
                Self.record("CSS.Layout.Grid.body", expected: 28) { Benchmark.consume(grid.body) }
            }
        }
    #endif
#endif
