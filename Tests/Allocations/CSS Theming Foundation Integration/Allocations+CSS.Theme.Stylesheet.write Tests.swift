#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import CSS_Theming
    import CSS_Theming_Foundation_Integration
    import Testing

    extension Allocations {
        @Test
        func `Writing a theme sheet writes its text and then the file`() {
            let sheet = CSS.Theme.current.stylesheet
            // CEILING: the text of the sheet, the folder and the paths that Foundation makes.
            Self.record("CSS.Theme.Stylesheet.write(to:name:)", expected: 788) {
                do { Benchmark.consume(try sheet.write(to: "a")) } catch {}
            }
        }
    }
#endif
