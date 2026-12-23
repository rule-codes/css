#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CSS
    import Testing
    import W3C_CSS
    import W3C_CSS_Values

    extension Allocations {
        static let current: W3C.CSS.Color = .currentColor
        static let currentProperty: W3C.CSS.Color.Property = .currentColor

        @Test
        func `Deriving from a color with no components builds one boxed mix`() {
            Self.record("CSS.Color.init(light:dark:)", expected: 1) {
                Benchmark.consume(CSS.Color(light: Self.current))
            }
            Self.record("CSS.Color.Property.autoAdaptive(light:dark:)", expected: 1) {
                Benchmark.consume(CSS.Color.Property.autoAdaptive(light: Self.current))
            }
            Self.record("W3C.CSS.Color.adjustBrightness(by:)", expected: 1) {
                Benchmark.consume(Self.current.adjustBrightness(by: 1.5))
            }
            Self.record("W3C.CSS.Color.darker(by:)", expected: 1) {
                Benchmark.consume(Self.current.darker(by: 1.5))
            }
            Self.record("W3C.CSS.Color.lighter(by:)", expected: 1) {
                Benchmark.consume(Self.current.lighter(by: 1.5))
            }
            Self.record("W3C.CSS.Color.opacity(_:)", expected: 1) {
                Benchmark.consume(Self.current.opacity(1.5))
            }
            Self.record("W3C.CSS.Color.Property.lighter(by:)", expected: 1) {
                Benchmark.consume(Self.currentProperty.lighter(by: 1.5))
            }
            Self.record("W3C.CSS.Color.Property.opacity(_:)", expected: 1) {
                Benchmark.consume(Self.currentProperty.opacity(1.5))
            }
        }

        @Test
        func `The midpoint of two colours`() {
            let color = CSS.Color(light: .hex("ffffff"), dark: .hex("000000"))
            let other = CSS.Color(light: .hex("000000"), dark: .hex("ffffff"))
            // CEILING: the colour values of W3C CSS it builds.
            Self.record("CSS.Color.midpoint(from:to:)", expected: 2) {
                Benchmark.consume(CSS.Color.midpoint(from: color, to: other))
            }
        }

        @Test
        func `A colour readable on another`() {
            let color = CSS.Color(light: .hex("ffffff"), dark: .hex("000000"))
            // CEILING: the colour values of W3C CSS it builds.
            Self.record("CSS.Color.readable(on:)", expected: 1) {
                Benchmark.consume(CSS.Color.readable(on: color))
            }
        }
    }
#endif
