import W3C_CSS
import W3C_CSS_Values

extension DarkModeColor.Theme {
    public struct Background: Sendable {
        public var primary: DarkModeColor
        public var secondary: DarkModeColor
        public var tertiary: DarkModeColor

        public var elevated: DarkModeColor
        public var grouped: DarkModeColor

        public var selected: DarkModeColor
        public var highlighted: DarkModeColor

        public var button: DarkModeColor
        public var hover: DarkModeColor

        public var error: DarkModeColor
        public var success: DarkModeColor
        public var warning: DarkModeColor
        public var info: DarkModeColor
        public var neutral: DarkModeColor

        public var muted: DarkModeColor.Theme.Background.Muted

        public init(
            primary: DarkModeColor,
            secondary: DarkModeColor,
            tertiary: DarkModeColor,
            elevated: DarkModeColor,
            grouped: DarkModeColor,
            selected: DarkModeColor,
            highlighted: DarkModeColor,
            button: DarkModeColor,
            hover: DarkModeColor? = nil,
            error: DarkModeColor,
            success: DarkModeColor,
            warning: DarkModeColor,
            info: DarkModeColor? = nil,
            neutral: DarkModeColor? = nil,
            muted: DarkModeColor.Theme.Background.Muted? = nil
        ) {
            self.primary = primary
            self.secondary = secondary
            self.tertiary = tertiary
            self.elevated = elevated
            self.grouped = grouped
            self.selected = selected
            self.highlighted = highlighted
            self.button = button
            self.hover = hover ?? button
            self.error = error
            self.success = success
            self.warning = warning
            self.info = info ?? highlighted
            self.neutral = neutral ?? secondary
            self.muted = muted ?? .init(error: error, success: success, warning: warning, info: highlighted)
        }
    }
}

extension DarkModeColor.Theme.Background {
    @available(
        *,
        deprecated,
        message: "Write hover: for buttonHover:, and muted: .init(error:success:warning:info:) for the four muted colours."
    )
    @_disfavoredOverload
    public init(
        primary: DarkModeColor,
        secondary: DarkModeColor,
        tertiary: DarkModeColor,
        elevated: DarkModeColor,
        grouped: DarkModeColor,
        selected: DarkModeColor,
        highlighted: DarkModeColor,
        button: DarkModeColor,
        buttonHover: DarkModeColor? = nil,
        error: DarkModeColor,
        errorMuted: DarkModeColor? = nil,
        success: DarkModeColor,
        successMuted: DarkModeColor? = nil,
        warning: DarkModeColor,
        warningMuted: DarkModeColor? = nil,
        info: DarkModeColor? = nil,
        infoMuted: DarkModeColor? = nil,
        neutral: DarkModeColor? = nil
    ) {
        self.init(
            primary: primary,
            secondary: secondary,
            tertiary: tertiary,
            elevated: elevated,
            grouped: grouped,
            selected: selected,
            highlighted: highlighted,
            button: button,
            hover: buttonHover,
            error: error,
            success: success,
            warning: warning,
            info: info,
            neutral: neutral,
            muted: .init(
                error: errorMuted ?? error,
                success: successMuted ?? success,
                warning: warningMuted ?? warning,
                info: infoMuted ?? highlighted
            )
        )
    }

    @available(*, deprecated, renamed: "hover")
    public var buttonHover: DarkModeColor {
        get { hover }
        set { hover = newValue }
    }

    @available(*, deprecated, message: "rewrite: muted.error")
    public var errorMuted: DarkModeColor {
        get { muted.error }
        set { muted.error = newValue }
    }

    @available(*, deprecated, message: "rewrite: muted.success")
    public var successMuted: DarkModeColor {
        get { muted.success }
        set { muted.success = newValue }
    }

    @available(*, deprecated, message: "rewrite: muted.warning")
    public var warningMuted: DarkModeColor {
        get { muted.warning }
        set { muted.warning = newValue }
    }

    @available(*, deprecated, message: "rewrite: muted.info")
    public var infoMuted: DarkModeColor {
        get { muted.info }
        set { muted.info = newValue }
    }
}

extension DarkModeColor.Theme.Background {
    public static var apple: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("000000")),
            secondary: .init(light: .hex("f2f2f7"), dark: .hex("1c1c1e")),
            tertiary: .init(light: .hex("ffffff"), dark: .hex("2c2c2e")),
            elevated: .init(light: .hex("f2f2f7"), dark: .hex("2c2c2e")),
            grouped: .init(light: .hex("f2f2f7"), dark: .hex("000000")),
            selected: .init(light: .hex("d1d1d6"), dark: .hex("3a3a3c")),
            highlighted: .init(
                light: .hex("007aff").opacity(0.15),
                dark: .hex("0a84ff").opacity(0.15)
            ),
            button: .init(light: .hex("007aff"), dark: .hex("0a84ff")),
            hover: .init(light: .hex("0051d5"), dark: .hex("0870e6")),
            error: .init(light: .hex("ff3b30"), dark: .hex("ff453a")),
            success: .init(light: .hex("34c759"), dark: .hex("30d158")),
            warning: .init(light: .hex("ff9500"), dark: .hex("ff9f0a")),
            info: .init(light: .hex("e6f3ff"), dark: .hex("0a2540")),
            neutral: .init(light: .hex("e5e5e7"), dark: .hex("2c2c2e")),
            muted: .init(
                error: .init(
                    light: .hex("ffebe9").opacity(0.5),
                    dark: .hex("3a0f0c").opacity(0.5)
                ),
                success: .init(
                    light: .hex("e6f4ea").opacity(0.5),
                    dark: .hex("0d2f1f").opacity(0.5)
                ),
                warning: .init(
                    light: .hex("fff4e5").opacity(0.5),
                    dark: .hex("3a2003").opacity(0.5)
                ),
                info: .init(light: .hex("e6f3ff").opacity(0.5), dark: .hex("0a2540").opacity(0.5))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var `default`: Self {
        .init(
            primary: .init(light: .hex("FFFFFF"), dark: .hex("121212")),
            secondary: .init(light: .hex("F2F2F7"), dark: .hex("1C1C1E")),
            tertiary: .init(light: .hex("EBEBEB"), dark: .hex("2C2C2E")),
            elevated: .init(light: .hex("FFFFFF"), dark: .hex("1C1C1E")),
            grouped: .init(light: .hex("F2F2F7"), dark: .hex("1C1C1E")),
            selected: .init(light: .hex("DCDCDC"), dark: .hex("3A3A3C")),
            highlighted: .init(
                light: .hex("E5E5EA").opacity(0.6),
                dark: .hex("3A3A3C").opacity(0.6)
            ),
            button: .init(light: .hex("e5e7eb"), dark: .hex("374151")),
            hover: .init(light: .hex("d1d5db"), dark: .hex("4b5563")),
            error: .init(light: .hex("FFC0C0"), dark: .hex("863432")),
            success: .init(light: .hex("dcfce7"), dark: .hex("14532d")),
            warning: .init(light: .hex("FFEAAD"), dark: .hex("8F7723")),
            info: .init(light: .hex("dbeafe"), dark: .hex("1e3a8a")),
            neutral: .init(light: .hex("F2F2F7"), dark: .hex("1C1C1E")),
            muted: .init(
                error: .init(light: .hex("EFDCDC"), dark: .hex("402E2B")),
                success: .init(
                    light: .hex("dcfce7").opacity(0.5),
                    dark: .hex("14532d").opacity(0.5)
                ),
                warning: .init(light: .hex("EFE9D6"), dark: .hex("413B29")),
                info: .init(light: .hex("dbeafe").opacity(0.5), dark: .hex("1e3a8a").opacity(0.5))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var documentation: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("0f172a")),
            secondary: .init(light: .hex("f9fafb"), dark: .hex("1e293b")),
            tertiary: .init(light: .hex("f3f4f6"), dark: .hex("334155")),
            elevated: .init(light: .hex("ffffff"), dark: .hex("1e293b")),
            grouped: .init(light: .hex("f9fafb"), dark: .hex("0f172a")),
            selected: .init(light: .hex("eff6ff"), dark: .hex("1e3a8a")),
            highlighted: .init(
                light: .hex("fef3c7").opacity(0.5),
                dark: .hex("78350f").opacity(0.5)
            ),
            button: .init(light: .hex("2563eb"), dark: .hex("3b82f6")),
            hover: .init(light: .hex("1d4ed8"), dark: .hex("2563eb")),
            error: .init(light: .hex("fee2e2"), dark: .hex("450a0a")),
            success: .init(light: .hex("d1fae5"), dark: .hex("064e3b")),
            warning: .init(light: .hex("fef3c7"), dark: .hex("451a03")),
            info: .init(light: .hex("dbeafe"), dark: .hex("1e3a8a")),
            neutral: .init(light: .hex("f9fafb"), dark: .hex("1e293b")),
            muted: .init(
                error: .init(
                    light: .hex("fee2e2").opacity(0.5),
                    dark: .hex("450a0a").opacity(0.5)
                ),
                success: .init(
                    light: .hex("d1fae5").opacity(0.5),
                    dark: .hex("064e3b").opacity(0.5)
                ),
                warning: .init(
                    light: .hex("fef3c7").opacity(0.5),
                    dark: .hex("451a03").opacity(0.5)
                ),
                info: .init(light: .hex("dbeafe").opacity(0.5), dark: .hex("1e3a8a").opacity(0.5))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var github: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("0d1117")),
            secondary: .init(light: .hex("f6f8fa"), dark: .hex("161b22")),
            tertiary: .init(light: .hex("ffffff"), dark: .hex("161b22")),
            elevated: .init(light: .hex("ffffff"), dark: .hex("161b22")),
            grouped: .init(light: .hex("f6f8fa"), dark: .hex("010409")),
            selected: .init(light: .hex("0969da").opacity(0.1), dark: .hex("388bfd").opacity(0.2)),
            highlighted: .init(
                light: .hex("0969da").opacity(0.15),
                dark: .hex("1158c7").opacity(0.4)
            ),
            button: .init(light: .hex("1f883d"), dark: .hex("238636")),
            hover: .init(light: .hex("1c8139"), dark: .hex("2ea043")),
            error: .init(light: .hex("ffebe9"), dark: .hex("85141c")),
            success: .init(light: .hex("dafbe1"), dark: .hex("0f2816")),
            warning: .init(light: .hex("fff8c5"), dark: .hex("3a2200")),
            info: .init(light: .hex("ddf4ff"), dark: .hex("0c2d6b")),
            neutral: .init(light: .hex("f6f8fa"), dark: .hex("161b22")),
            muted: .init(
                error: .init(light: .hex("ffebe9"), dark: .hex("7f1d1d")),
                success: .init(light: .hex("dafbe1"), dark: .hex("064e3b")),
                warning: .init(light: .hex("fff8c5"), dark: .hex("451a03")),
                info: .init(light: .hex("ddf4ff"), dark: .hex("0c2d6b"))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var minimal: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("000000")),
            secondary: .init(light: .hex("f5f5f5"), dark: .hex("111111")),
            tertiary: .init(light: .hex("eeeeee"), dark: .hex("222222")),
            elevated: .init(light: .hex("ffffff"), dark: .hex("111111")),
            grouped: .init(light: .hex("f5f5f5"), dark: .hex("000000")),
            selected: .init(light: .hex("e0e0e0"), dark: .hex("333333")),
            highlighted: .init(
                light: .hex("ffff00").opacity(0.3),
                dark: .hex("ffff00").opacity(0.2)
            ),
            button: .init(light: .hex("000000"), dark: .hex("ffffff")),
            hover: .init(light: .hex("333333"), dark: .hex("cccccc")),
            error: .init(light: .hex("ffcccc"), dark: .hex("330000")),
            success: .init(light: .hex("ccffcc"), dark: .hex("003300")),
            warning: .init(light: .hex("ffffcc"), dark: .hex("333300")),
            info: .init(light: .hex("ccddff"), dark: .hex("003366")),
            neutral: .init(light: .hex("f5f5f5"), dark: .hex("111111")),
            muted: .init(
                error: .init(
                    light: .hex("ffcccc").opacity(0.5),
                    dark: .hex("330000").opacity(0.5)
                ),
                success: .init(
                    light: .hex("ccffcc").opacity(0.5),
                    dark: .hex("003300").opacity(0.5)
                ),
                warning: .init(
                    light: .hex("ffffcc").opacity(0.5),
                    dark: .hex("333300").opacity(0.5)
                ),
                info: .init(light: .hex("ccddff").opacity(0.5), dark: .hex("003366").opacity(0.5))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var slate: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("020617")),
            secondary: .init(light: .hex("f1f5f9"), dark: .hex("0f172a")),
            tertiary: .init(light: .hex("e2e8f0"), dark: .hex("1e293b")),
            elevated: .init(light: .hex("ffffff"), dark: .hex("1e293b")),
            grouped: .init(light: .hex("f8fafc"), dark: .hex("0f172a")),
            selected: .init(light: .hex("cbd5e1"), dark: .hex("334155")),
            highlighted: .init(
                light: .hex("e2e8f0").opacity(0.8),
                dark: .hex("475569").opacity(0.5)
            ),
            button: .init(light: .hex("f1f5f9"), dark: .hex("1e293b")),
            hover: .init(light: .hex("e2e8f0"), dark: .hex("334155")),
            error: .init(light: .hex("fee2e2"), dark: .hex("450a0a")),
            success: .init(light: .hex("dcfce7"), dark: .hex("14532d")),
            warning: .init(light: .hex("fef3c7"), dark: .hex("451a03")),
            info: .init(light: .hex("dbeafe"), dark: .hex("1e3a8a")),
            neutral: .init(light: .hex("f1f5f9"), dark: .hex("0f172a")),
            muted: .init(
                error: .init(
                    light: .hex("fee2e2").opacity(0.5),
                    dark: .hex("450a0a").opacity(0.5)
                ),
                success: .init(
                    light: .hex("dcfce7").opacity(0.5),
                    dark: .hex("14532d").opacity(0.5)
                ),
                warning: .init(
                    light: .hex("fef3c7").opacity(0.5),
                    dark: .hex("451a03").opacity(0.5)
                ),
                info: .init(light: .hex("dbeafe").opacity(0.5), dark: .hex("1e3a8a").opacity(0.5))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var stone: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("0c0a09")),
            secondary: .init(light: .hex("f5f5f4"), dark: .hex("1c1917")),
            tertiary: .init(light: .hex("e7e5e4"), dark: .hex("292524")),
            elevated: .init(light: .hex("ffffff"), dark: .hex("292524")),
            grouped: .init(light: .hex("fafaf9"), dark: .hex("1c1917")),
            selected: .init(light: .hex("d6d3d1"), dark: .hex("44403c")),
            highlighted: .init(
                light: .hex("e7e5e4").opacity(0.8),
                dark: .hex("57534e").opacity(0.5)
            ),
            button: .init(light: .hex("f5f5f4"), dark: .hex("292524")),
            hover: .init(light: .hex("e7e5e4"), dark: .hex("44403c")),
            error: .init(light: .hex("fef2f2"), dark: .hex("450a0a")),
            success: .init(light: .hex("f0fdf4"), dark: .hex("14532d")),
            warning: .init(light: .hex("fffbeb"), dark: .hex("451a03")),
            info: .init(light: .hex("dbeafe"), dark: .hex("1e3a8a")),
            neutral: .init(light: .hex("f5f5f4"), dark: .hex("1c1917")),
            muted: .init(
                error: .init(
                    light: .hex("fef2f2").opacity(0.5),
                    dark: .hex("450a0a").opacity(0.5)
                ),
                success: .init(
                    light: .hex("f0fdf4").opacity(0.5),
                    dark: .hex("14532d").opacity(0.5)
                ),
                warning: .init(
                    light: .hex("fffbeb").opacity(0.5),
                    dark: .hex("451a03").opacity(0.5)
                ),
                info: .init(light: .hex("dbeafe").opacity(0.5), dark: .hex("1e3a8a").opacity(0.5))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var swift: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("1d1d1f")),
            secondary: .init(light: .hex("f5f5f7"), dark: .hex("2c2c2e")),
            tertiary: .init(light: .hex("efeff4"), dark: .hex("3a3a3c")),
            elevated: .init(light: .hex("ffffff"), dark: .hex("2c2c2e")),
            grouped: .init(light: .hex("f2f2f7"), dark: .hex("1d1d1f")),
            selected: .init(light: .hex("f05138").opacity(0.1), dark: .hex("ff6952").opacity(0.2)),
            highlighted: .init(
                light: .hex("f05138").opacity(0.15),
                dark: .hex("ff6952").opacity(0.25)
            ),
            button: .init(light: .hex("f05138"), dark: .hex("ff6952")),
            hover: .init(light: .hex("d9402e"), dark: .hex("ff8066")),
            error: .init(light: .hex("ffebe9"), dark: .hex("3a1915")),
            success: .init(light: .hex("dcfce7"), dark: .hex("14532d")),
            warning: .init(light: .hex("fef3c7"), dark: .hex("451a03")),
            info: .init(light: .hex("e6f3ff"), dark: .hex("1e3a5f")),
            neutral: .init(light: .hex("f5f5f7"), dark: .hex("2c2c2e")),
            muted: .init(
                error: .init(
                    light: .hex("ffebe9").opacity(0.5),
                    dark: .hex("3a1915").opacity(0.5)
                ),
                success: .init(
                    light: .hex("dcfce7").opacity(0.5),
                    dark: .hex("14532d").opacity(0.5)
                ),
                warning: .init(
                    light: .hex("fef3c7").opacity(0.5),
                    dark: .hex("451a03").opacity(0.5)
                ),
                info: .init(light: .hex("e6f3ff").opacity(0.5), dark: .hex("1e3a5f").opacity(0.5))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var vapor: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("111827")),
            secondary: .init(light: .hex("f3f4f6"), dark: .hex("1f2937")),
            tertiary: .init(light: .hex("e5e7eb"), dark: .hex("374151")),
            elevated: .init(light: .hex("ffffff"), dark: .hex("374151")),
            grouped: .init(light: .hex("f9fafb"), dark: .hex("1f2937")),
            selected: .init(light: .hex("7561e5").opacity(0.1), dark: .hex("9376e0").opacity(0.2)),
            highlighted: .init(
                light: .hex("7561e5").opacity(0.15),
                dark: .hex("9376e0").opacity(0.25)
            ),
            button: .init(light: .hex("7561e5"), dark: .hex("9376e0")),
            hover: .init(light: .hex("6d52a3"), dark: .hex("a485e6")),
            error: .init(light: .hex("fee2e2"), dark: .hex("7f1d1d")),
            success: .init(light: .hex("d1fae5"), dark: .hex("064e3b")),
            warning: .init(light: .hex("fed7aa"), dark: .hex("7c2d12")),
            info: .init(light: .hex("dbeafe"), dark: .hex("1e3a8a")),
            neutral: .init(light: .hex("f3f4f6"), dark: .hex("1f2937")),
            muted: .init(
                error: .init(
                    light: .hex("fee2e2").opacity(0.5),
                    dark: .hex("7f1d1d").opacity(0.5)
                ),
                success: .init(
                    light: .hex("d1fae5").opacity(0.5),
                    dark: .hex("064e3b").opacity(0.5)
                ),
                warning: .init(
                    light: .hex("fed7aa").opacity(0.5),
                    dark: .hex("7c2d12").opacity(0.5)
                ),
                info: .init(light: .hex("dbeafe").opacity(0.5), dark: .hex("1e3a8a").opacity(0.5))
            )
        )
    }
}

extension DarkModeColor.Theme.Background {
    public static var zinc: Self {
        .init(
            primary: .init(light: .hex("ffffff"), dark: .hex("09090b")),
            secondary: .init(light: .hex("f4f4f5"), dark: .hex("18181b")),
            tertiary: .init(light: .hex("e4e4e7"), dark: .hex("27272a")),
            elevated: .init(light: .hex("ffffff"), dark: .hex("27272a")),
            grouped: .init(light: .hex("fafafa"), dark: .hex("18181b")),
            selected: .init(light: .hex("d4d4d8"), dark: .hex("3f3f46")),
            highlighted: .init(
                light: .hex("e4e4e7").opacity(0.8),
                dark: .hex("52525b").opacity(0.5)
            ),
            button: .init(light: .hex("f4f4f5"), dark: .hex("27272a")),
            hover: .init(light: .hex("e4e4e7"), dark: .hex("3f3f46")),
            error: .init(light: .hex("fee2e2"), dark: .hex("450a0a")),
            success: .init(light: .hex("dcfce7"), dark: .hex("14532d")),
            warning: .init(light: .hex("fef3c7"), dark: .hex("451a03")),
            info: .init(light: .hex("dbeafe"), dark: .hex("1e3a8a")),
            neutral: .init(light: .hex("f4f4f5"), dark: .hex("18181b")),
            muted: .init(
                error: .init(
                    light: .hex("fee2e2").opacity(0.5),
                    dark: .hex("450a0a").opacity(0.5)
                ),
                success: .init(
                    light: .hex("dcfce7").opacity(0.5),
                    dark: .hex("14532d").opacity(0.5)
                ),
                warning: .init(
                    light: .hex("fef3c7").opacity(0.5),
                    dark: .hex("451a03").opacity(0.5)
                ),
                info: .init(light: .hex("dbeafe").opacity(0.5), dark: .hex("1e3a8a").opacity(0.5))
            )
        )
    }
}
