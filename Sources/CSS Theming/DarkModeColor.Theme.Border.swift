import W3C_CSS

extension DarkModeColor.Theme {
    public struct Border: Sendable {
        public var primary: DarkModeColor
        public var secondary: DarkModeColor
        public var tertiary: DarkModeColor

        public var selected: DarkModeColor
        public var highlighted: DarkModeColor
        public var hover: DarkModeColor

        public var button: DarkModeColor

        public var error: DarkModeColor
        public var success: DarkModeColor
        public var warning: DarkModeColor
        public var info: DarkModeColor
        public var neutral: DarkModeColor

        public var muted: DarkModeColor.Theme.Border.Muted

        public init(
            primary: DarkModeColor,
            secondary: DarkModeColor,
            tertiary: DarkModeColor,
            selected: DarkModeColor,
            highlighted: DarkModeColor,
            hover: DarkModeColor? = nil,
            button: DarkModeColor,
            error: DarkModeColor,
            success: DarkModeColor,
            warning: DarkModeColor,
            info: DarkModeColor? = nil,
            neutral: DarkModeColor? = nil,
            muted: DarkModeColor.Theme.Border.Muted? = nil
        ) {
            self.primary = primary
            self.secondary = secondary
            self.tertiary = tertiary
            self.selected = selected
            self.highlighted = highlighted
            self.hover = hover ?? highlighted
            self.button = button
            self.error = error
            self.success = success
            self.warning = warning
            self.info = info ?? highlighted
            self.neutral = neutral ?? secondary
            self.muted = muted ?? .init(info: highlighted)
        }
    }
}

extension DarkModeColor.Theme.Border {
    @available(*, deprecated, renamed: "init(primary:secondary:tertiary:selected:highlighted:hover:button:error:success:warning:info:neutral:muted:)")
    @_disfavoredOverload
    public init(
        primary: DarkModeColor,
        secondary: DarkModeColor,
        tertiary: DarkModeColor,
        selected: DarkModeColor,
        highlighted: DarkModeColor,
        hover: DarkModeColor? = nil,
        button: DarkModeColor,
        error: DarkModeColor,
        success: DarkModeColor,
        warning: DarkModeColor,
        info: DarkModeColor? = nil,
        infoMuted: DarkModeColor? = nil,
        neutral: DarkModeColor? = nil
    ) {
        self.init(
            primary: primary,
            secondary: secondary,
            tertiary: tertiary,
            selected: selected,
            highlighted: highlighted,
            hover: hover,
            button: button,
            error: error,
            success: success,
            warning: warning,
            info: info,
            neutral: neutral,
            muted: .init(info: infoMuted ?? highlighted)
        )
    }

    @available(*, deprecated, message: "rewrite: muted.info")
    public var infoMuted: DarkModeColor {
        get { muted.info }
        set { muted.info = newValue }
    }
}

extension DarkModeColor.Theme.Border {
    public static var apple: Self {
        .init(
            primary: .init(light: .hex("c6c6c8"), dark: .hex("38383a")),
            secondary: .init(light: .hex("e5e5e7"), dark: .hex("2c2c2e")),
            tertiary: .init(light: .hex("d1d1d6"), dark: .hex("48484a")),
            selected: .init(light: .hex("d1d1d6"), dark: .hex("3a3a3c")),
            highlighted: .init(
                light: .hex("007aff").opacity(0.15),
                dark: .hex("0a84ff").opacity(0.15)
            ),
            hover: .init(light: .hex("d1d1d6").opacity(0.8), dark: .hex("3a3a3c").opacity(0.8)),
            button: .init(light: .hex("007aff"), dark: .hex("0a84ff")),
            error: .init(light: .hex("ff3b30"), dark: .hex("ff453a")),
            success: .init(light: .hex("34c759"), dark: .hex("30d158")),
            warning: .init(light: .hex("ff9500"), dark: .hex("ff9f0a")),
            info: .init(light: .hex("007aff"), dark: .hex("0a84ff")),
            neutral: .init(light: .hex("e5e5e7"), dark: .hex("2c2c2e")),
            muted: .init(info: .init(light: .hex("007aff").opacity(0.5), dark: .hex("0a84ff").opacity(0.5)))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var `default`: Self {
        .init(
            primary: .init(light: .hex("FFFFFF"), dark: .hex("121212")),
            secondary: .init(light: .hex("F2F2F7"), dark: .hex("1C1C1E")),
            tertiary: .init(light: .hex("EBEBEB"), dark: .hex("2C2C2E")),
            selected: .init(light: .hex("DCDCDC"), dark: .hex("3A3A3C")),
            highlighted: .init(
                light: .hex("E5E5EA").opacity(0.6),
                dark: .hex("3A3A3C").opacity(0.6)
            ),
            hover: .init(light: .hex("DCDCDC").opacity(0.8), dark: .hex("3A3A3C").opacity(0.8)),
            button: .init(light: .hex("e5e7eb"), dark: .hex("374151")),
            error: .init(light: .hex("E31315"), dark: .hex("E21415")),
            success: .init(light: .hex("dcfce7"), dark: .hex("14532d")),
            warning: .init(light: .hex("FEC300"), dark: .hex("FEC300")),
            info: .init(light: .hex("dbeafe"), dark: .hex("1e3a8a")),
            neutral: .init(light: .hex("F2F2F7"), dark: .hex("1C1C1E")),
            muted: .init(info: .init(light: .hex("dbeafe").opacity(0.5), dark: .hex("1e3a8a").opacity(0.5)))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var documentation: Self {
        .init(
            primary: .init(light: .hex("e5e7eb"), dark: .hex("374151")),
            secondary: .init(light: .hex("d1d5db"), dark: .hex("4b5563")),
            tertiary: .init(light: .hex("f3f4f6"), dark: .hex("334155")),
            selected: .init(light: .hex("eff6ff"), dark: .hex("1e3a8a")),
            highlighted: .init(
                light: .hex("fef3c7").opacity(0.5),
                dark: .hex("78350f").opacity(0.5)
            ),
            hover: .init(light: .hex("eff6ff").opacity(0.8), dark: .hex("1e3a8a").opacity(0.8)),
            button: .init(light: .hex("2563eb"), dark: .hex("3b82f6")),
            error: .init(light: .hex("fee2e2"), dark: .hex("450a0a")),
            success: .init(light: .hex("d1fae5"), dark: .hex("064e3b")),
            warning: .init(light: .hex("fef3c7"), dark: .hex("451a03")),
            info: .init(light: .hex("2563eb"), dark: .hex("3b82f6")),
            neutral: .init(light: .hex("f9fafb"), dark: .hex("1e293b")),
            muted: .init(info: .init(light: .hex("2563eb").opacity(0.5), dark: .hex("3b82f6").opacity(0.5)))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var github: Self {
        .init(
            primary: .init(light: .hex("d1d9e0"), dark: .hex("30363d")),
            secondary: .init(light: .hex("d1d9e0"), dark: .hex("21262d")),
            tertiary: .init(light: .hex("d1d9e0"), dark: .hex("30363d")),
            selected: .init(light: .hex("0969da").opacity(0.1), dark: .hex("388bfd").opacity(0.2)),
            highlighted: .init(
                light: .hex("0969da").opacity(0.15),
                dark: .hex("1158c7").opacity(0.4)
            ),
            hover: .init(light: .hex("d1d9e0b3"), dark: .hex("30363db3")),
            button: .init(light: .hex("1f883d"), dark: .hex("238636")),
            error: .init(light: .hex("cf222e"), dark: .hex("f85149")),
            success: .init(light: .hex("1f883d"), dark: .hex("3fb950")),
            warning: .init(light: .hex("9a6700"), dark: .hex("d29922")),
            info: .init(light: .hex("0969da"), dark: .hex("58a6ff")),
            neutral: .init(light: .hex("59636e"), dark: .hex("8b949e")),
            muted: .init(info: .init(light: .hex("54aeff66"), dark: .hex("388bfd33")))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var minimal: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("000000")),
            secondary: .init(light: .hex("f5f5f5"), dark: .hex("111111")),
            tertiary: .init(light: .hex("eeeeee"), dark: .hex("222222")),
            selected: .init(light: .hex("e0e0e0"), dark: .hex("333333")),
            highlighted: .init(
                light: .hex("ffff00").opacity(0.3),
                dark: .hex("ffff00").opacity(0.2)
            ),
            hover: .init(light: .hex("e0e0e0").opacity(0.8), dark: .hex("333333").opacity(0.8)),
            button: .init(light: .hex("000000"), dark: .hex("ffffff")),
            error: .init(light: .hex("ffcccc"), dark: .hex("330000")),
            success: .init(light: .hex("ccffcc"), dark: .hex("003300")),
            warning: .init(light: .hex("ffffcc"), dark: .hex("333300")),
            info: .init(light: .hex("1976d2"), dark: .hex("42a5f5")),
            neutral: .init(light: .hex("f5f5f5"), dark: .hex("111111")),
            muted: .init(info: .init(light: .hex("1976d2").opacity(0.5), dark: .hex("42a5f5").opacity(0.5)))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var slate: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("020617")),
            secondary: .init(light: .hex("f1f5f9"), dark: .hex("0f172a")),
            tertiary: .init(light: .hex("e2e8f0"), dark: .hex("1e293b")),
            selected: .init(light: .hex("cbd5e1"), dark: .hex("334155")),
            highlighted: .init(
                light: .hex("e2e8f0").opacity(0.8),
                dark: .hex("475569").opacity(0.5)
            ),
            hover: .init(light: .hex("cbd5e1").opacity(0.8), dark: .hex("334155").opacity(0.8)),
            button: .init(light: .hex("f1f5f9"), dark: .hex("1e293b")),
            error: .init(light: .hex("fee2e2"), dark: .hex("450a0a")),
            success: .init(light: .hex("dcfce7"), dark: .hex("14532d")),
            warning: .init(light: .hex("fef3c7"), dark: .hex("451a03")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            neutral: .init(light: .hex("f1f5f9"), dark: .hex("0f172a")),
            muted: .init(info: .init(light: .hex("3b82f6").opacity(0.5), dark: .hex("60a5fa").opacity(0.5)))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var stone: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("0c0a09")),
            secondary: .init(light: .hex("f5f5f4"), dark: .hex("1c1917")),
            tertiary: .init(light: .hex("e7e5e4"), dark: .hex("292524")),
            selected: .init(light: .hex("d6d3d1"), dark: .hex("44403c")),
            highlighted: .init(
                light: .hex("e7e5e4").opacity(0.8),
                dark: .hex("57534e").opacity(0.5)
            ),
            hover: .init(light: .hex("d6d3d1").opacity(0.8), dark: .hex("44403c").opacity(0.8)),
            button: .init(light: .hex("f5f5f4"), dark: .hex("292524")),
            error: .init(light: .hex("fef2f2"), dark: .hex("450a0a")),
            success: .init(light: .hex("f0fdf4"), dark: .hex("14532d")),
            warning: .init(light: .hex("fffbeb"), dark: .hex("451a03")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            neutral: .init(light: .hex("f5f5f4"), dark: .hex("1c1917")),
            muted: .init(info: .init(light: .hex("3b82f6").opacity(0.5), dark: .hex("60a5fa").opacity(0.5)))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var swift: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("1d1d1f")),
            secondary: .init(light: .hex("f5f5f7"), dark: .hex("2c2c2e")),
            tertiary: .init(light: .hex("efeff4"), dark: .hex("3a3a3c")),
            selected: .init(light: .hex("f05138").opacity(0.1), dark: .hex("ff6952").opacity(0.2)),
            highlighted: .init(
                light: .hex("f05138").opacity(0.15),
                dark: .hex("ff6952").opacity(0.25)
            ),
            hover: .init(light: .hex("f05138").opacity(0.08), dark: .hex("ff6952").opacity(0.16)),
            button: .init(light: .hex("f05138"), dark: .hex("ff6952")),
            error: .init(light: .hex("ffebe9"), dark: .hex("3a1915")),
            success: .init(light: .hex("dcfce7"), dark: .hex("14532d")),
            warning: .init(light: .hex("fef3c7"), dark: .hex("451a03")),
            info: .init(light: .hex("005ab5"), dark: .hex("4da6ff")),
            neutral: .init(light: .hex("f5f5f7"), dark: .hex("2c2c2e")),
            muted: .init(info: .init(light: .hex("005ab5").opacity(0.5), dark: .hex("4da6ff").opacity(0.5)))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var vapor: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("111827")),
            secondary: .init(light: .hex("f3f4f6"), dark: .hex("1f2937")),
            tertiary: .init(light: .hex("e5e7eb"), dark: .hex("374151")),
            selected: .init(light: .hex("7561e5").opacity(0.1), dark: .hex("9376e0").opacity(0.2)),
            highlighted: .init(
                light: .hex("7561e5").opacity(0.15),
                dark: .hex("9376e0").opacity(0.25)
            ),
            hover: .init(light: .hex("7561e5").opacity(0.08), dark: .hex("9376e0").opacity(0.16)),
            button: .init(light: .hex("7561e5"), dark: .hex("9376e0")),
            error: .init(light: .hex("fee2e2"), dark: .hex("7f1d1d")),
            success: .init(light: .hex("d1fae5"), dark: .hex("064e3b")),
            warning: .init(light: .hex("fed7aa"), dark: .hex("7c2d12")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            neutral: .init(light: .hex("f3f4f6"), dark: .hex("1f2937")),
            muted: .init(info: .init(light: .hex("3b82f6").opacity(0.5), dark: .hex("60a5fa").opacity(0.5)))
        )
    }
}

extension DarkModeColor.Theme.Border {
    public static var zinc: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("09090b")),
            secondary: .init(light: .hex("f4f4f5"), dark: .hex("18181b")),
            tertiary: .init(light: .hex("e4e4e7"), dark: .hex("27272a")),
            selected: .init(light: .hex("d4d4d8"), dark: .hex("3f3f46")),
            highlighted: .init(
                light: .hex("e4e4e7").opacity(0.8),
                dark: .hex("52525b").opacity(0.5)
            ),
            hover: .init(light: .hex("d4d4d8").opacity(0.8), dark: .hex("3f3f46").opacity(0.8)),
            button: .init(light: .hex("f4f4f5"), dark: .hex("27272a")),
            error: .init(light: .hex("fee2e2"), dark: .hex("450a0a")),
            success: .init(light: .hex("dcfce7"), dark: .hex("14532d")),
            warning: .init(light: .hex("fef3c7"), dark: .hex("451a03")),
            info: .init(light: .hex("3b82f6"), dark: .hex("60a5fa")),
            neutral: .init(light: .hex("f4f4f5"), dark: .hex("18181b")),
            muted: .init(info: .init(light: .hex("3b82f6").opacity(0.5), dark: .hex("60a5fa").opacity(0.5)))
        )
    }
}
