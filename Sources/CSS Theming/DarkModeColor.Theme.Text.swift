import W3C_CSS
import W3C_CSS_Values

extension DarkModeColor.Theme {
    public struct Text: Sendable {
        public var primary: DarkModeColor
        public var secondary: DarkModeColor
        public var tertiary: DarkModeColor

        public var link: DarkModeColor
        public var hover: DarkModeColor
        public var button: DarkModeColor

        public var error: DarkModeColor
        public var success: DarkModeColor
        public var warning: DarkModeColor
        public var info: DarkModeColor
        public var neutral: DarkModeColor

        public var inverted: DarkModeColor
        public var disabled: DarkModeColor

        public init(
            primary: DarkModeColor,
            secondary: DarkModeColor,
            tertiary: DarkModeColor,
            link: DarkModeColor,
            hover: DarkModeColor? = nil,
            button: DarkModeColor,
            error: DarkModeColor,
            success: DarkModeColor,
            warning: DarkModeColor,
            info: DarkModeColor? = nil,
            neutral: DarkModeColor? = nil,
            inverted: DarkModeColor,
            disabled: DarkModeColor
        ) {
            self.primary = primary
            self.secondary = secondary
            self.tertiary = tertiary
            self.link = link
            self.hover = hover ?? link
            self.button = button
            self.error = error
            self.success = success
            self.warning = warning
            self.info = info ?? link
            self.neutral = neutral ?? secondary
            self.inverted = inverted
            self.disabled = disabled
        }
    }
}

extension DarkModeColor.Theme.Text {
    @available(*, deprecated, renamed: "init(primary:secondary:tertiary:link:hover:button:error:success:warning:info:neutral:inverted:disabled:)")
    @_disfavoredOverload
    public init(
        primary: DarkModeColor,
        secondary: DarkModeColor,
        tertiary: DarkModeColor,
        link: DarkModeColor,
        linkHover: DarkModeColor? = nil,
        button: DarkModeColor,
        error: DarkModeColor,
        success: DarkModeColor,
        warning: DarkModeColor,
        info: DarkModeColor? = nil,
        neutral: DarkModeColor? = nil,
        inverted: DarkModeColor,
        disabled: DarkModeColor
    ) {
        self.init(
            primary: primary,
            secondary: secondary,
            tertiary: tertiary,
            link: link,
            hover: linkHover,
            button: button,
            error: error,
            success: success,
            warning: warning,
            info: info,
            neutral: neutral,
            inverted: inverted,
            disabled: disabled
        )
    }

    @available(*, deprecated, renamed: "hover")
    public var linkHover: DarkModeColor {
        get { hover }
        set { hover = newValue }
    }
}

extension DarkModeColor.Theme.Text {
    static var apple: Self {
        .init(
            primary: .init(light: .hex("000000"), dark: .hex("ffffff")),
            secondary: .init(light: .hex("3c3c43").opacity(0.6), dark: .hex("ebebf5").opacity(0.6)),
            tertiary: .init(light: .hex("3c3c43").opacity(0.3), dark: .hex("ebebf5").opacity(0.3)),
            link: .init(light: .hex("007aff"), dark: .hex("0a84ff")),
            hover: .init(light: .hex("007aff").opacity(0.8), dark: .hex("0a84ff").opacity(0.8)),
            button: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            error: .init(light: .hex("ff3b30"), dark: .hex("ff453a")),
            success: .init(light: .hex("34c759"), dark: .hex("30d158")),
            warning: .init(light: .hex("ff9500"), dark: .hex("ff9f0a")),
            info: .init(light: .hex("007aff"), dark: .hex("0a84ff")),
            neutral: .init(light: .hex("3c3c43").opacity(0.6), dark: .hex("ebebf5").opacity(0.6)),
            inverted: .init(light: .hex("ffffff"), dark: .hex("000000")),
            disabled: .init(light: .hex("3c3c43").opacity(0.2), dark: .hex("ebebf5").opacity(0.2))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var `default`: Self {
        .init(
            primary: .init(light: .hex("000000"), dark: .hex("FFFFFF")),
            secondary: .init(light: .hex("3C3C43").opacity(0.6), dark: .hex("EBEBF5").opacity(0.6)),
            tertiary: .init(light: .hex("3C3C43").opacity(0.3), dark: .hex("EBEBF5").opacity(0.3)),
            link: .init(light: .hex("0066cc"), dark: .hex("4d94ff")),
            hover: .init(light: .hex("0066cc").opacity(0.8), dark: .hex("4d94ff").opacity(0.8)),
            button: .init(light: .hex("000000"), dark: .hex("FFFFFF")),
            error: .init(light: .hex("CA0900"), dark: .hex("ED2239")),
            success: .init(light: .hex("34C759"), dark: .hex("30D158")),
            warning: .init(light: .hex("FFBA00"), dark: .hex("FFC502")),
            info: .init(light: .hex("0066cc"), dark: .hex("4d94ff")),
            neutral: .init(light: .hex("3C3C43").opacity(0.6), dark: .hex("EBEBF5").opacity(0.6)),
            inverted: .init(light: .hex("FFFFFF"), dark: .hex("000000")),
            disabled: .init(light: .hex("3C3C43").opacity(0.2), dark: .hex("EBEBF5").opacity(0.2))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var documentation: Self {
        .init(
            primary: .init(light: .hex("111827"), dark: .hex("f9fafb")),
            secondary: .init(light: .hex("4b5563"), dark: .hex("d1d5db")),
            tertiary: .init(light: .hex("9ca3af"), dark: .hex("6b7280")),
            link: .init(light: .hex("2563eb"), dark: .hex("3b82f6")),
            hover: .init(light: .hex("2563eb").opacity(0.8), dark: .hex("3b82f6").opacity(0.8)),
            button: .init(light: .hex("ffffff"), dark: .hex("111827")),
            error: .init(light: .hex("b91c1c"), dark: .hex("f87171")),
            success: .init(light: .hex("047857"), dark: .hex("34d399")),
            warning: .init(light: .hex("a16207"), dark: .hex("fbbf24")),
            info: .init(light: .hex("2563eb"), dark: .hex("3b82f6")),
            neutral: .init(light: .hex("4b5563"), dark: .hex("d1d5db")),
            inverted: .init(light: .hex("f9fafb"), dark: .hex("111827")),
            disabled: .init(light: .hex("d1d5db"), dark: .hex("4b5563"))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var github: Self {
        .init(
            primary: .init(light: .hex("1f2328"), dark: .hex("e6edf3")),
            secondary: .init(light: .hex("59636e"), dark: .hex("7d8590")),
            tertiary: .init(light: .hex("59636e"), dark: .hex("8b949e")),
            link: .init(light: .hex("0969da"), dark: .hex("58a6ff")),
            hover: .init(light: .hex("0969da").opacity(0.8), dark: .hex("58a6ff").opacity(0.8)),
            button: .init(light: .hex("ffffff"), dark: .hex("ffffff")),
            error: .init(light: .hex("cf222e"), dark: .hex("f85149")),
            success: .init(light: .hex("1f883d"), dark: .hex("3fb950")),
            warning: .init(light: .hex("9a6700"), dark: .hex("d29922")),
            info: .init(light: .hex("0969da"), dark: .hex("58a6ff")),
            neutral: .init(light: .hex("59636e"), dark: .hex("8b949e")),
            inverted: .init(light: .hex("ffffff"), dark: .hex("010409")),
            disabled: .init(light: .hex("818b98"), dark: .hex("484f58"))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var minimal: Self {
        .init(
            primary: .init(light: .hex("000000"), dark: .hex("ffffff")),
            secondary: .init(light: .hex("333333"), dark: .hex("cccccc")),
            tertiary: .init(light: .hex("757575"), dark: .hex("9e9e9e")),
            link: .init(light: .hex("1976d2"), dark: .hex("42a5f5")),
            hover: .init(light: .hex("1976d2").opacity(0.8), dark: .hex("42a5f5").opacity(0.8)),
            button: .init(light: .hex("ffffff"), dark: .hex("000000")),
            error: .init(light: .hex("d32f2f"), dark: .hex("ef5350")),
            success: .init(light: .hex("388e3c"), dark: .hex("66bb6a")),
            warning: .init(light: .hex("cc6600"), dark: .hex("ff9933")),
            info: .init(light: .hex("1976d2"), dark: .hex("42a5f5")),
            neutral: .init(light: .hex("333333"), dark: .hex("cccccc")),
            inverted: .init(light: .hex("ffffff"), dark: .hex("000000")),
            disabled: .init(light: .hex("cccccc"), dark: .hex("333333"))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var slate: Self {
        .init(
            primary: .init(light: .hex("020617"), dark: .hex("f1f5f9")),
            secondary: .init(light: .hex("475569"), dark: .hex("cbd5e1")),
            tertiary: .init(light: .hex("94a3b8"), dark: .hex("64748b")),
            link: .init(light: .hex("2563eb"), dark: .hex("60a5fa")),
            hover: .init(light: .hex("2563eb").opacity(0.8), dark: .hex("60a5fa").opacity(0.8)),
            button: .init(light: .hex("ffffff"), dark: .hex("020617")),
            error: .init(light: .hex("dc2626"), dark: .hex("ef4444")),
            success: .init(light: .hex("16a34a"), dark: .hex("22c55e")),
            warning: .init(light: .hex("ca8a04"), dark: .hex("eab308")),
            info: .init(light: .hex("2563eb"), dark: .hex("60a5fa")),
            neutral: .init(light: .hex("475569"), dark: .hex("cbd5e1")),
            inverted: .init(light: .hex("f1f5f9"), dark: .hex("020617")),
            disabled: .init(light: .hex("cbd5e1"), dark: .hex("475569"))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var stone: Self {
        .init(
            primary: .init(light: .hex("0c0a09"), dark: .hex("fafaf9")),
            secondary: .init(light: .hex("57534e"), dark: .hex("d6d3d1")),
            tertiary: .init(light: .hex("a8a29e"), dark: .hex("78716c")),
            link: .init(light: .hex("2563eb"), dark: .hex("60a5fa")),
            hover: .init(light: .hex("2563eb").opacity(0.8), dark: .hex("60a5fa").opacity(0.8)),
            button: .init(light: .hex("1c1917"), dark: .hex("e7e5e4")),
            error: .init(light: .hex("dc2626"), dark: .hex("ef4444")),
            success: .init(light: .hex("16a34a"), dark: .hex("22c55e")),
            warning: .init(light: .hex("ca8a04"), dark: .hex("eab308")),
            info: .init(light: .hex("2563eb"), dark: .hex("60a5fa")),
            neutral: .init(light: .hex("57534e"), dark: .hex("d6d3d1")),
            inverted: .init(light: .hex("fafaf9"), dark: .hex("0c0a09")),
            disabled: .init(light: .hex("d6d3d1"), dark: .hex("57534e"))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var swift: Self {
        .init(
            primary: .init(light: .hex("000000"), dark: .hex("ffffff")),
            secondary: .init(light: .hex("5e5e5e"), dark: .hex("adadad")),
            tertiary: .init(light: .hex("8e8e8e"), dark: .hex("6e6e6e")),
            link: .init(light: .hex("f05138"), dark: .hex("ff6952")),
            hover: .init(light: .hex("f05138").opacity(0.8), dark: .hex("ff6952").opacity(0.8)),
            button: .init(light: .hex("ffffff"), dark: .hex("000000")),
            error: .init(light: .hex("d70015"), dark: .hex("ff453a")),
            success: .init(light: .hex("00a944"), dark: .hex("32d74b")),
            warning: .init(light: .hex("f05138"), dark: .hex("ff6952")),
            info: .init(light: .hex("005ab5"), dark: .hex("4da6ff")),
            neutral: .init(light: .hex("5e5e5e"), dark: .hex("adadad")),
            inverted: .init(light: .hex("ffffff"), dark: .hex("000000")),
            disabled: .init(light: .hex("c6c6c6"), dark: .hex("48484a"))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var vapor: Self {
        .init(
            primary: .init(light: .hex("111827"), dark: .hex("f9fafb")),
            secondary: .init(light: .hex("4b5563"), dark: .hex("d1d5db")),
            tertiary: .init(light: .hex("9ca3af"), dark: .hex("6b7280")),
            link: .init(light: .hex("7561e5"), dark: .hex("9376e0")),
            hover: .init(light: .hex("7561e5").opacity(0.8), dark: .hex("9376e0").opacity(0.8)),
            button: .init(light: .hex("ffffff"), dark: .hex("111827")),
            error: .init(light: .hex("dc2626"), dark: .hex("ef4444")),
            success: .init(light: .hex("059669"), dark: .hex("10b981")),
            warning: .init(light: .hex("d97706"), dark: .hex("f59e0b")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            neutral: .init(light: .hex("4b5563"), dark: .hex("d1d5db")),
            inverted: .init(light: .hex("f9fafb"), dark: .hex("111827")),
            disabled: .init(light: .hex("d1d5db"), dark: .hex("4b5563"))
        )
    }
}

extension DarkModeColor.Theme.Text {
    static var zinc: Self {
        .init(
            primary: .init(light: .hex("09090b"), dark: .hex("fafafa")),
            secondary: .init(light: .hex("52525b"), dark: .hex("d4d4d8")),
            tertiary: .init(light: .hex("a1a1aa"), dark: .hex("71717a")),
            link: .init(light: .hex("2563eb"), dark: .hex("60a5fa")),
            hover: .init(light: .hex("2563eb").opacity(0.8), dark: .hex("60a5fa").opacity(0.8)),
            button: .init(light: .hex("ffffff"), dark: .hex("09090b")),
            error: .init(light: .hex("dc2626"), dark: .hex("ef4444")),
            success: .init(light: .hex("16a34a"), dark: .hex("22c55e")),
            warning: .init(light: .hex("ca8a04"), dark: .hex("eab308")),
            info: .init(light: .hex("2563eb"), dark: .hex("60a5fa")),
            neutral: .init(light: .hex("52525b"), dark: .hex("d4d4d8")),
            inverted: .init(light: .hex("fafafa"), dark: .hex("09090b")),
            disabled: .init(light: .hex("d4d4d8"), dark: .hex("52525b"))
        )
    }
}
