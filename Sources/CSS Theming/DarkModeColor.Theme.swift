import Synchronization
import W3C_CSS
import W3C_CSS_Values

extension DarkModeColor {
    public struct Theme: Sendable {
        public var gray: DarkModeColor
        public var blue: DarkModeColor
        public var green: DarkModeColor
        public var purple: DarkModeColor
        public var red: DarkModeColor
        public var yellow: DarkModeColor
        public var orange: DarkModeColor
        public var teal: DarkModeColor
        public var cyan: DarkModeColor
        public var pink: DarkModeColor
        public var brown: DarkModeColor
        public var black: DarkModeColor
        public var white: DarkModeColor
        public var off: DarkModeColor.Theme.Off
        public var neutral: DarkModeColor
        public var info: DarkModeColor
        public var text: DarkModeColor.Theme.Text
        public var background: DarkModeColor.Theme.Background
        public var border: DarkModeColor.Theme.Border
        public var branding: DarkModeColor.Theme.Branding
    }
}

extension DarkModeColor.Theme {

    private static let _preparedStorage: Mutex<DarkModeColor.Theme> = Mutex(.default)

    @TaskLocal private static var _scoped: DarkModeColor.Theme? = nil

    public static var current: DarkModeColor.Theme {
        _scoped ?? _preparedStorage.withLock { $0 }
    }

    public static func _prepare(_ value: DarkModeColor.Theme) {
        _preparedStorage.withLock { $0 = value }
    }
}

extension DarkModeColor {
    public static var theme: DarkModeColor.Theme {
        DarkModeColor.Theme.current
    }
}

extension DarkModeColor {
    public static var text: DarkModeColor.Theme.Text {
        DarkModeColor.Theme.current.text
    }
}

extension DarkModeColor {
    public static var background: DarkModeColor.Theme.Background {
        DarkModeColor.Theme.current.background
    }
}

extension DarkModeColor {
    public static var border: DarkModeColor.Theme.Border {
        DarkModeColor.Theme.current.border
    }
}

extension DarkModeColor {
    public static var branding: DarkModeColor.Theme.Branding {
        DarkModeColor.Theme.current.branding
    }
}

extension DarkModeColor {
    public static var gray: Self { DarkModeColor.Theme.current.gray }
    public static var black: Self { DarkModeColor.Theme.current.black }
    public static var white: Self { DarkModeColor.Theme.current.white }
    public static var off: DarkModeColor.Theme.Off { DarkModeColor.Theme.current.off }
    public static var cyan: Self { DarkModeColor.Theme.current.cyan }
    public static var teal: Self { DarkModeColor.Theme.current.teal }
    public static var pink: Self { DarkModeColor.Theme.current.pink }
    public static var brown: Self { DarkModeColor.Theme.current.brown }
    public static var orange: Self { DarkModeColor.Theme.current.orange }
    public static var green: Self { DarkModeColor.Theme.current.green }
    public static var purple: Self { DarkModeColor.Theme.current.purple }
    public static var blue: Self { DarkModeColor.Theme.current.blue }
    public static var red: Self { DarkModeColor.Theme.current.red }
    public static var yellow: Self { DarkModeColor.Theme.current.yellow }
    public static var neutral: Self { DarkModeColor.Theme.current.neutral }
    public static var info: Self { DarkModeColor.Theme.current.info }

    public static let transparent: Self = .init(light: .transparent, dark: .transparent)
}

extension DarkModeColor {
    public static let card: Self = .init(
        light: .rgb(red: 245, green: 246, blue: 248),
        dark: .rgb(red: 25, green: 25, blue: 27)
    )
}

extension DarkModeColor {
    public static let button: Self = .card
}

extension DarkModeColor.Theme {

    /// Runs `operation` with `theme` as the current theme, for the current task and its child tasks.
    public static func with<R, Failure: Swift.Error>(
        _ theme: DarkModeColor.Theme,
        operation: () throws(Failure) -> R
    ) throws(Failure) -> R {
        try $_scoped.withValue(theme) { Result { () throws(Failure) -> R in try operation() } }.get()
    }

    nonisolated(nonsending)
        public static func with<R, Failure: Swift.Error>(
            _ theme: DarkModeColor.Theme,
            operation: nonisolated(nonsending) () async throws(Failure) -> R
        ) async throws(Failure) -> R
    {
        try await $_scoped.withValue(theme) { () async -> Result<R, Failure> in
            do throws(Failure) {
                return .success(try await operation())
            } catch {
                return .failure(error)
            }
        }
        .get()
    }
}

extension DarkModeColor.Theme {
    @available(*, deprecated, renamed: "with(_:operation:)")
    public static func withValue<R, Failure: Swift.Error>(
        _ theme: DarkModeColor.Theme,
        operation: () throws(Failure) -> R
    ) throws(Failure) -> R {
        try with(theme, operation: operation)
    }

    @available(*, deprecated, renamed: "with(_:operation:)")
    nonisolated(nonsending)
        public static func withValue<R, Failure: Swift.Error>(
            _ theme: DarkModeColor.Theme,
            operation: nonisolated(nonsending) () async throws(Failure) -> R
        ) async throws(Failure) -> R
    {
        try await with(theme, operation: operation)
    }

    @available(*, deprecated, message: "rewrite: off.black")
    public var offBlack: DarkModeColor {
        get { off.black }
        set { off.black = newValue }
    }

    @available(*, deprecated, message: "rewrite: off.white")
    public var offWhite: DarkModeColor {
        get { off.white }
        set { off.white = newValue }
    }
}

extension DarkModeColor {
    @available(*, deprecated, message: "rewrite: off.black")
    public static var offBlack: Self { off.black }

    @available(*, deprecated, message: "rewrite: off.white")
    public static var offWhite: Self { off.white }

    @available(*, deprecated, renamed: "card")
    public static var cardBackground: Self { card }

    @available(*, deprecated, renamed: "button")
    public static var buttonBackground: Self { button }
}

extension DarkModeColor.Theme {
    public static var apple: Self {
        .init(
            gray: .init(light: .hex("8e8e93"), dark: .hex("98989d")),
            blue: .init(light: .hex("007aff"), dark: .hex("0a84ff")),
            green: .init(light: .hex("34c759"), dark: .hex("30d158")),
            purple: .init(light: .hex("5856d6"), dark: .hex("5e5ce6")),
            red: .init(light: .hex("ff3b30"), dark: .hex("ff453a")),
            yellow: .init(light: .hex("ffcc00"), dark: .hex("ffd60a")),
            orange: .init(light: .hex("ff9500"), dark: .hex("ff9f0a")),
            teal: .init(light: .hex("5ac8fa"), dark: .hex("64d2ff")),
            cyan: .init(light: .hex("5ac8fa"), dark: .hex("64d2ff")),
            pink: .init(light: .hex("ff2d55"), dark: .hex("ff375f")),
            brown: .init(light: .hex("a2845e"), dark: .hex("ac8e68")),
            black: .init(light: .hex("000000"), dark: .hex("000000")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("1c1c1e"), dark: .hex("1c1c1e")), white: .init(light: .hex("f2f2f7"), dark: .hex("f2f2f7"))),
            neutral: .init(light: .hex("8e8e93"), dark: .hex("98989d")),
            info: .init(light: .hex("007aff"), dark: .hex("0a84ff")),
            text: .apple,
            background: .apple,
            border: .apple,
            branding: .apple
        )
    }
}

extension DarkModeColor.Theme {
    public static var `default`: Self {
        .init(
            gray: .gray500,
            blue: .blue500,
            green: .green500,
            purple: .purple500,
            red: .red500,
            yellow: .yellow500,
            orange: .orange500,
            teal: .teal500,
            cyan: .cyan500,
            pink: .pink500,
            brown: .brown500,
            black: .init(light: .hex("121212"), dark: .hex("121212")),
            white: .init(light: .hex("fff"), dark: .hex("fff")),
            off: .init(black: .init(light: .hex("171717"), dark: .hex("171717")), white: .init(light: .hex("fafafa"), dark: .hex("fafafa"))),
            neutral: .gray500,
            info: .blue500,
            text: .default,
            background: .default,
            border: .default,
            branding: .default
        )
    }
}

extension DarkModeColor.Theme {
    public static var documentation: Self {
        .init(
            gray: .init(light: .hex("6b7280"), dark: .hex("9ca3af")),
            blue: .init(light: .hex("2563eb"), dark: .hex("3b82f6")),
            green: .init(light: .hex("059669"), dark: .hex("10b981")),
            purple: .init(light: .hex("7c3aed"), dark: .hex("8b5cf6")),
            red: .init(light: .hex("dc2626"), dark: .hex("ef4444")),
            yellow: .init(light: .hex("ca8a04"), dark: .hex("eab308")),
            orange: .init(light: .hex("ea580c"), dark: .hex("f97316")),
            teal: .init(light: .hex("0d9488"), dark: .hex("14b8a6")),
            cyan: .init(light: .hex("0891b2"), dark: .hex("06b6d4")),
            pink: .init(light: .hex("db2777"), dark: .hex("ec4899")),
            brown: .init(light: .hex("92400e"), dark: .hex("b45309")),
            black: .init(light: .hex("000000"), dark: .hex("000000")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("18181b"), dark: .hex("18181b")), white: .init(light: .hex("fafafa"), dark: .hex("fafafa"))),
            neutral: .init(light: .hex("6b7280"), dark: .hex("9ca3af")),
            info: .init(light: .hex("2563eb"), dark: .hex("3b82f6")),
            text: .documentation,
            background: .documentation,
            border: .documentation,
            branding: .documentation
        )
    }
}

extension DarkModeColor.Theme {
    public static var github: Self {
        .init(
            gray: .init(light: .hex("59636e"), dark: .hex("7d8590")),
            blue: .init(light: .hex("0969da"), dark: .hex("2f81f7")),
            green: .init(light: .hex("1f883d"), dark: .hex("3fb950")),
            purple: .init(light: .hex("8250df"), dark: .hex("a371f7")),
            red: .init(light: .hex("cf222e"), dark: .hex("f85149")),
            yellow: .init(light: .hex("eac54f"), dark: .hex("d29922")),
            orange: .init(light: .hex("bc4c00"), dark: .hex("f0883e")),
            teal: .init(light: .hex("1b7c83"), dark: .hex("39c5cf")),
            cyan: .init(light: .hex("1f6feb"), dark: .hex("79c0ff")),
            pink: .init(light: .hex("bf3989"), dark: .hex("f778ba")),
            brown: .init(light: .hex("953800"), dark: .hex("bd561d")),
            black: .init(light: .hex("1f2328"), dark: .hex("010409")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("24292f"), dark: .hex("0d1117")), white: .init(light: .hex("f6f8fa"), dark: .hex("f0f6fc"))),
            neutral: .init(light: .hex("59636e"), dark: .hex("8b949e")),
            info: .init(light: .hex("0969da"), dark: .hex("58a6ff")),
            text: .github,
            background: .github,
            border: .github,
            branding: .github
        )
    }
}

extension DarkModeColor.Theme {
    public static var minimal: Self {
        .init(
            gray: .init(light: .hex("757575"), dark: .hex("9e9e9e")),
            blue: .init(light: .hex("1976d2"), dark: .hex("42a5f5")),
            green: .init(light: .hex("388e3c"), dark: .hex("66bb6a")),
            purple: .init(light: .hex("6600cc"), dark: .hex("9933ff")),
            red: .init(light: .hex("d32f2f"), dark: .hex("ef5350")),
            yellow: .init(light: .hex("ccaa00"), dark: .hex("ffdd00")),
            orange: .init(light: .hex("ff6600"), dark: .hex("ff9933")),
            teal: .init(light: .hex("008888"), dark: .hex("00cccc")),
            cyan: .init(light: .hex("0099cc"), dark: .hex("00ccff")),
            pink: .init(light: .hex("cc0066"), dark: .hex("ff3399")),
            brown: .init(light: .hex("663300"), dark: .hex("996633")),
            black: .init(light: .hex("000000"), dark: .hex("000000")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("111111"), dark: .hex("111111")), white: .init(light: .hex("f5f5f5"), dark: .hex("f5f5f5"))),
            neutral: .init(light: .hex("757575"), dark: .hex("9e9e9e")),
            info: .init(light: .hex("1976d2"), dark: .hex("42a5f5")),
            text: .minimal,
            background: .minimal,
            border: .minimal,
            branding: .minimal
        )
    }
}

extension DarkModeColor.Theme {
    public static var slate: Self {
        .init(
            gray: .init(light: .hex("64748b"), dark: .hex("94a3b8")),
            blue: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            green: .init(light: .hex("10b981"), dark: .hex("34d399")),
            purple: .init(light: .hex("8b5cf6"), dark: .hex("a78bfa")),
            red: .init(light: .hex("ef4444"), dark: .hex("f87171")),
            yellow: .init(light: .hex("eab308"), dark: .hex("facc15")),
            orange: .init(light: .hex("f97316"), dark: .hex("fb923c")),
            teal: .init(light: .hex("14b8a6"), dark: .hex("2dd4bf")),
            cyan: .init(light: .hex("06b6d4"), dark: .hex("22d3ee")),
            pink: .init(light: .hex("ec4899"), dark: .hex("f472b6")),
            brown: .init(light: .hex("92400e"), dark: .hex("d97706")),
            black: .init(light: .hex("020617"), dark: .hex("020617")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("0f172a"), dark: .hex("0f172a")), white: .init(light: .hex("f8fafc"), dark: .hex("f8fafc"))),
            neutral: .init(light: .hex("64748b"), dark: .hex("94a3b8")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            text: .slate,
            background: .slate,
            border: .slate,
            branding: .slate
        )
    }
}

extension DarkModeColor.Theme {
    public static var stone: Self {
        .init(
            gray: .init(light: .hex("78716c"), dark: .hex("a8a29e")),
            blue: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            green: .init(light: .hex("10b981"), dark: .hex("34d399")),
            purple: .init(light: .hex("8b5cf6"), dark: .hex("a78bfa")),
            red: .init(light: .hex("ef4444"), dark: .hex("f87171")),
            yellow: .init(light: .hex("eab308"), dark: .hex("facc15")),
            orange: .init(light: .hex("f97316"), dark: .hex("fb923c")),
            teal: .init(light: .hex("14b8a6"), dark: .hex("2dd4bf")),
            cyan: .init(light: .hex("06b6d4"), dark: .hex("22d3ee")),
            pink: .init(light: .hex("ec4899"), dark: .hex("f472b6")),
            brown: .init(light: .hex("92400e"), dark: .hex("d97706")),
            black: .init(light: .hex("0c0a09"), dark: .hex("0c0a09")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("1c1917"), dark: .hex("1c1917")), white: .init(light: .hex("fafaf9"), dark: .hex("fafaf9"))),
            neutral: .init(light: .hex("78716c"), dark: .hex("a8a29e")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            text: .stone,
            background: .stone,
            border: .stone,
            branding: .stone
        )
    }
}

extension DarkModeColor.Theme {
    public static var swift: Self {
        .init(
            gray: .init(light: .hex("6b7280"), dark: .hex("9ca3af")),
            blue: .init(light: .hex("005ab5"), dark: .hex("4da6ff")),
            green: .init(light: .hex("10b981"), dark: .hex("34d399")),
            purple: .init(light: .hex("8b5cf6"), dark: .hex("a78bfa")),
            red: .init(light: .hex("ef4444"), dark: .hex("f87171")),
            yellow: .init(light: .hex("facc15"), dark: .hex("fde047")),
            orange: .init(light: .hex("f05138"), dark: .hex("ff6952")),
            teal: .init(light: .hex("14b8a6"), dark: .hex("2dd4bf")),
            cyan: .init(light: .hex("06b6d4"), dark: .hex("22d3ee")),
            pink: .init(light: .hex("ec4899"), dark: .hex("f472b6")),
            brown: .init(light: .hex("92400e"), dark: .hex("d97706")),
            black: .init(light: .hex("000000"), dark: .hex("000000")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("1d1d1f"), dark: .hex("1d1d1f")), white: .init(light: .hex("f5f5f7"), dark: .hex("f5f5f7"))),
            neutral: .init(light: .hex("6b7280"), dark: .hex("9ca3af")),
            info: .init(light: .hex("005ab5"), dark: .hex("4da6ff")),
            text: .swift,
            background: .swift,
            border: .swift,
            branding: .swift
        )
    }
}

extension DarkModeColor.Theme {
    public static var vapor: Self {
        .init(
            gray: .init(light: .hex("6b7280"), dark: .hex("9ca3af")),
            blue: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            green: .init(light: .hex("10b981"), dark: .hex("34d399")),
            purple: .init(light: .hex("7561e5"), dark: .hex("9376e0")),
            red: .init(light: .hex("ef4444"), dark: .hex("f87171")),
            yellow: .init(light: .hex("f59e0b"), dark: .hex("fbbf24")),
            orange: .init(light: .hex("f97316"), dark: .hex("fb923c")),
            teal: .init(light: .hex("14b8a6"), dark: .hex("2dd4bf")),
            cyan: .init(light: .hex("06b6d4"), dark: .hex("22d3ee")),
            pink: .init(light: .hex("ec4899"), dark: .hex("f472b6")),
            brown: .init(light: .hex("92400e"), dark: .hex("d97706")),
            black: .init(light: .hex("111827"), dark: .hex("111827")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("1f2937"), dark: .hex("1f2937")), white: .init(light: .hex("f9fafb"), dark: .hex("f9fafb"))),
            neutral: .init(light: .hex("6b7280"), dark: .hex("9ca3af")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            text: .vapor,
            background: .vapor,
            border: .vapor,
            branding: .vapor
        )
    }
}

extension DarkModeColor.Theme {
    public static var zinc: Self {
        .init(
            gray: .init(light: .hex("71717a"), dark: .hex("a1a1aa")),
            blue: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            green: .init(light: .hex("10b981"), dark: .hex("34d399")),
            purple: .init(light: .hex("8b5cf6"), dark: .hex("a78bfa")),
            red: .init(light: .hex("ef4444"), dark: .hex("f87171")),
            yellow: .init(light: .hex("eab308"), dark: .hex("facc15")),
            orange: .init(light: .hex("f97316"), dark: .hex("fb923c")),
            teal: .init(light: .hex("14b8a6"), dark: .hex("2dd4bf")),
            cyan: .init(light: .hex("06b6d4"), dark: .hex("22d3ee")),
            pink: .init(light: .hex("ec4899"), dark: .hex("f472b6")),
            brown: .init(light: .hex("92400e"), dark: .hex("d97706")),
            black: .init(light: .hex("09090b"), dark: .hex("09090b")),
            white: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            off: .init(black: .init(light: .hex("18181b"), dark: .hex("18181b")), white: .init(light: .hex("fafafa"), dark: .hex("fafafa"))),
            neutral: .init(light: .hex("71717a"), dark: .hex("a1a1aa")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            text: .zinc,
            background: .zinc,
            border: .zinc,
            branding: .zinc
        )
    }
}
