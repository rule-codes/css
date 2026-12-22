#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import CSS_Theming
    import Testing

    extension Allocations {
        static let scopedTheme = CSS.Theme.current
        static let scopedFont = CSS.Font.Defaults.current
        static let scopedResult = 1

        @Test
        func `An async scope binds one task local for each value it scopes`() {
            Self.record("CSS.Theme.with(_: CSS.Theme, operation: () async throws(Failure) -> R)", expected: 1) {
                Benchmark.consume(await CSS.Theme.with(Self.scopedTheme, operation: { Self.scopedResult }))
            }
            Self.record("CSS.Font.Defaults.with(_: CSS.Font.Defaults, operation: () async throws(Failure) -> R)", expected: 1) {
                Benchmark.consume(await CSS.Font.Defaults.with(Self.scopedFont, operation: { Self.scopedResult }))
            }
            Self.record("CSS.Theming.with(_: (inout CSS.Theming) -> Void, operation: () async throws(Failure) -> R)", expected: 2) {
                Benchmark.consume(await CSS.Theming.with({ _ in }, operation: { Self.scopedResult }))
            }
        }
    }
#endif
