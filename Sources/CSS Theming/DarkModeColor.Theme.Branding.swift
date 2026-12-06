import W3C_CSS
import W3C_CSS_Values

extension DarkModeColor.Theme {
    public struct Branding: Sendable {
        public var primary: DarkModeColor
        public var secondary: DarkModeColor
        public var accent: DarkModeColor
        public var subtle: DarkModeColor.Theme.Branding.Subtle

        public init(
            primary: DarkModeColor,
            secondary: DarkModeColor,
            accent: DarkModeColor,
            subtle: DarkModeColor.Theme.Branding.Subtle
        ) {
            self.primary = primary
            self.secondary = secondary
            self.accent = accent
            self.subtle = subtle
        }
    }
}

extension DarkModeColor.Theme.Branding {
    @available(*, deprecated, renamed: "init(primary:secondary:accent:subtle:)")
    public init(
        primary: DarkModeColor,
        secondary: DarkModeColor,
        accent: DarkModeColor,
        primarySubtle: DarkModeColor,
        secondarySubtle: DarkModeColor
    ) {
        self.init(
            primary: primary,
            secondary: secondary,
            accent: accent,
            subtle: .init(primary: primarySubtle, secondary: secondarySubtle)
        )
    }

    @available(*, deprecated, message: "rewrite: subtle.primary")
    public var primarySubtle: DarkModeColor {
        get { subtle.primary }
        set { subtle.primary = newValue }
    }

    @available(*, deprecated, message: "rewrite: subtle.secondary")
    public var secondarySubtle: DarkModeColor {
        get { subtle.secondary }
        set { subtle.secondary = newValue }
    }
}

extension DarkModeColor.Theme.Branding {
    public static var apple: Self {
        .init(
            primary: .init(light: .hex("007aff"), dark: .hex("0a84ff")),
            secondary: .init(light: .hex("5856d6"), dark: .hex("5e5ce6")),
            accent: .init(light: .hex("ff9500"), dark: .hex("ff9f0a")),
            subtle: .init(
                primary: .init(
                    light: .hex("007aff").opacity(0.15),
                    dark: .hex("0a84ff").opacity(0.15)
                ),
                secondary: .init(
                    light: .hex("5856d6").opacity(0.15),
                    dark: .hex("5e5ce6").opacity(0.15)
                )
            )
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var `default`: Self {
        .init(
            primary: .init(light: .hex("0066cc"), dark: .hex("4d94ff")),
            secondary: .init(light: .hex("5856D6"), dark: .hex("5E5CE6")),
            accent: .init(light: .hex("FF9500"), dark: .hex("FF9F0A")),
            subtle: .init(
                primary: .init(
                    light: .hex("007AFF").opacity(0.2),
                    dark: .hex("0A84FF").opacity(0.2)
                ),
                secondary: .init(
                    light: .hex("5856D6").opacity(0.2),
                    dark: .hex("5E5CE6").opacity(0.2)
                )
            )
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var documentation: Self {
        .init(
            primary: .init(light: .hex("2563eb"), dark: .hex("3b82f6")),
            secondary: .init(light: .hex("059669"), dark: .hex("10b981")),
            accent: .init(light: .hex("f59e0b"), dark: .hex("fbbf24")),
            subtle: .init(primary: .init(light: .hex("dbeafe"), dark: .hex("1e3a8a")), secondary: .init(light: .hex("d1fae5"), dark: .hex("064e3b")))
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var github: Self {
        .init(
            primary: .init(light: .hex("0969da"), dark: .hex("58a6ff")),
            secondary: .init(light: .hex("1f883d"), dark: .hex("3fb950")),
            accent: .init(light: .hex("bc4c00"), dark: .hex("f0883e")),
            subtle: .init(primary: .init(light: .hex("ddf4ff"), dark: .hex("0c2d6b")), secondary: .init(light: .hex("dafbe1"), dark: .hex("0f2816")))
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var minimal: Self {
        .init(
            primary: .init(light: .hex("000000"), dark: .hex("ffffff")),
            secondary: .init(light: .hex("333333"), dark: .hex("cccccc")),
            accent: .init(light: .hex("1976d2"), dark: .hex("42a5f5")),
            subtle: .init(
                primary: .init(
                    light: .hex("000000").opacity(0.05),
                    dark: .hex("ffffff").opacity(0.05)
                ),
                secondary: .init(
                    light: .hex("333333").opacity(0.05),
                    dark: .hex("cccccc").opacity(0.05)
                )
            )
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var slate: Self {
        .init(
            primary: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            secondary: .init(light: .hex("8b5cf6"), dark: .hex("a78bfa")),
            accent: .init(light: .hex("f97316"), dark: .hex("fb923c")),
            subtle: .init(
                primary: .init(
                    light: .hex("3b82f6").opacity(0.1),
                    dark: .hex("60a5fa").opacity(0.2)
                ),
                secondary: .init(
                    light: .hex("8b5cf6").opacity(0.1),
                    dark: .hex("a78bfa").opacity(0.2)
                )
            )
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var stone: Self {
        .init(
            primary: .init(light: .hex("8b5cf6"), dark: .hex("a78bfa")),
            secondary: .init(light: .hex("f97316"), dark: .hex("fb923c")),
            accent: .init(light: .hex("10b981"), dark: .hex("34d399")),
            subtle: .init(
                primary: .init(
                    light: .hex("8b5cf6").opacity(0.1),
                    dark: .hex("a78bfa").opacity(0.2)
                ),
                secondary: .init(
                    light: .hex("f97316").opacity(0.1),
                    dark: .hex("fb923c").opacity(0.2)
                )
            )
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var swift: Self {
        .init(
            primary: .init(light: .hex("f05138"), dark: .hex("ff6952")),
            secondary: .init(light: .hex("005ab5"), dark: .hex("4da6ff")),
            accent: .init(light: .hex("ffcd3c"), dark: .hex("fde047")),
            subtle: .init(
                primary: .init(
                    light: .hex("f05138").opacity(0.15),
                    dark: .hex("ff6952").opacity(0.2)
                ),
                secondary: .init(
                    light: .hex("005ab5").opacity(0.15),
                    dark: .hex("4da6ff").opacity(0.2)
                )
            )
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var vapor: Self {
        .init(
            primary: .init(light: .hex("7561e5"), dark: .hex("9376e0")),
            secondary: .init(light: .hex("e535ab"), dark: .hex("f472b6")),
            accent: .init(light: .hex("14b8a6"), dark: .hex("2dd4bf")),
            subtle: .init(
                primary: .init(
                    light: .hex("7561e5").opacity(0.15),
                    dark: .hex("9376e0").opacity(0.2)
                ),
                secondary: .init(
                    light: .hex("ec4899").opacity(0.15),
                    dark: .hex("f472b6").opacity(0.2)
                )
            )
        )
    }
}

extension DarkModeColor.Theme.Branding {
    public static var zinc: Self {
        .init(
            primary: .init(light: .hex("18181b"), dark: .hex("fafafa")),
            secondary: .init(light: .hex("3f3f46"), dark: .hex("d4d4d8")),
            accent: .init(light: .hex("ef4444"), dark: .hex("f87171")),
            subtle: .init(
                primary: .init(
                    light: .hex("18181b").opacity(0.1),
                    dark: .hex("fafafa").opacity(0.1)
                ),
                secondary: .init(
                    light: .hex("3f3f46").opacity(0.1),
                    dark: .hex("d4d4d8").opacity(0.1)
                )
            )
        )
    }
}
