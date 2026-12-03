import CSS
import CSS_Standard

extension DarkModeColor.Theme {

    public var stylesheet: StyleSheet {
        DarkModeColor.Theme.StyleSheet(theme: self)
    }
}

extension DarkModeColor.Theme {
    public struct StyleSheet: CustomStringConvertible {
        let theme: DarkModeColor.Theme
    }
}

extension DarkModeColor.Theme.StyleSheet {
    /// The theme's custom properties, in the order the stylesheet declares them.
    public var variables: [(name: String, color: DarkModeColor)] {
        [
            (name: "color-gray", color: theme.gray),
            (name: "color-blue", color: theme.blue),
            (name: "color-green", color: theme.green),
            (name: "color-purple", color: theme.purple),
            (name: "color-red", color: theme.red),
            (name: "color-yellow", color: theme.yellow),
            (name: "color-orange", color: theme.orange),
            (name: "color-teal", color: theme.teal),
            (name: "color-cyan", color: theme.cyan),
            (name: "color-pink", color: theme.pink),
            (name: "color-brown", color: theme.brown),
            (name: "color-black", color: theme.black),
            (name: "color-off-black", color: theme.offBlack),
            (name: "color-white", color: theme.white),
            (name: "color-off-white", color: theme.offWhite),
            (name: "text-primary", color: theme.text.primary),
            (name: "text-secondary", color: theme.text.secondary),
            (name: "text-tertiary", color: theme.text.tertiary),
            (name: "text-link", color: theme.text.link),
            (name: "text-button", color: theme.text.button),
            (name: "text-error", color: theme.text.error),
            (name: "text-success", color: theme.text.success),
            (name: "text-warning", color: theme.text.warning),
            (name: "text-disabled", color: theme.text.disabled),
            (name: "background-primary", color: theme.background.primary),
            (name: "background-secondary", color: theme.background.secondary),
            (name: "background-tertiary", color: theme.background.tertiary),
            (name: "background-elevated", color: theme.background.elevated),
            (name: "background-grouped", color: theme.background.grouped),
            (name: "background-selected", color: theme.background.selected),
            (name: "background-highlighted", color: theme.background.highlighted),
            (name: "background-button", color: theme.background.button),
            (name: "background-error", color: theme.background.error),
            (name: "background-success", color: theme.background.success),
            (name: "background-warning", color: theme.background.warning),
            (name: "background-info", color: theme.background.info),
            (name: "border-primary", color: theme.border.primary),
            (name: "border-secondary", color: theme.border.secondary),
            (name: "border-tertiary", color: theme.border.tertiary),
            (name: "border-selected", color: theme.border.selected),
            (name: "border-highlighted", color: theme.border.highlighted),
            (name: "border-button", color: theme.border.button),
            (name: "border-error", color: theme.border.error),
            (name: "border-success", color: theme.border.success),
            (name: "border-warning", color: theme.border.warning),
            (name: "border-info", color: theme.border.info),
            (name: "branding-primary", color: theme.branding.primary),
            (name: "branding-secondary", color: theme.branding.secondary),
            (name: "branding-accent", color: theme.branding.accent),
            (name: "branding-primary-subtle", color: theme.branding.primarySubtle),
            (name: "branding-secondary-subtle", color: theme.branding.secondarySubtle),
            (name: "color-gray-translucent", color: theme.gray.opacity(0.2)),
            (name: "color-blue-translucent", color: theme.blue.opacity(0.2)),
            (name: "color-green-translucent", color: theme.green.opacity(0.2)),
            (name: "color-purple-translucent", color: theme.purple.opacity(0.2)),
            (name: "color-red-translucent", color: theme.red.opacity(0.2)),
            (name: "color-yellow-translucent", color: theme.yellow.opacity(0.2)),
            (name: "color-orange-translucent", color: theme.orange.opacity(0.2)),
            (name: "color-teal-translucent", color: theme.teal.opacity(0.2)),
            (name: "color-cyan-translucent", color: theme.cyan.opacity(0.2)),
            (name: "color-pink-translucent", color: theme.pink.opacity(0.2)),
            (name: "color-brown-translucent", color: theme.brown.opacity(0.2)),
            (name: "color-black-translucent", color: theme.black.opacity(0.2)),
            (name: "color-off-black-translucent", color: theme.offBlack.opacity(0.2)),
            (name: "color-white-translucent", color: theme.white.opacity(0.2)),
            (name: "color-off-white-translucent", color: theme.offWhite.opacity(0.2)),
        ]
    }
}

extension DarkModeColor.Theme.StyleSheet {
    public var description: String {
        """
        /* Generated Theme Stylesheet */
        \(Self.override(variables))

        /* Utility classes using CSS variables */
        .text-primary { color: var(--text-primary); }
        .text-secondary { color: var(--text-secondary); }
        .text-tertiary { color: var(--text-tertiary); }
        .text-link { color: var(--text-link); }
        .text-error { color: var(--text-error); }
        .text-success { color: var(--text-success); }
        .text-warning { color: var(--text-warning); }

        .bg-primary { background-color: var(--background-primary); }
        .bg-secondary { background-color: var(--background-secondary); }
        .bg-tertiary { background-color: var(--background-tertiary); }
        .bg-elevated { background-color: var(--background-elevated); }
        .bg-error { background-color: var(--background-error); }
        .bg-success { background-color: var(--background-success); }
        .bg-warning { background-color: var(--background-warning); }

        .border-primary { border-color: var(--border-primary); }
        .border-secondary { border-color: var(--border-secondary); }
        .border-tertiary { border-color: var(--border-tertiary); }
        .border-error { border-color: var(--border-error); }
        .border-success { border-color: var(--border-success); }
        .border-warning { border-color: var(--border-warning); }
        """

    }
}

extension DarkModeColor.Theme.StyleSheet {
    /// Declares each variable as a custom property, with a manual light and dark override.
    ///
    /// The light values go on `:root`. The dark values go under
    /// `@media (prefers-color-scheme: dark)` for `:root:not([data-theme="light"])`,
    /// and again on `:root[data-theme="dark"]`. A page that sets no `data-theme`
    /// follows the system setting. A page that sets `data-theme="light"` or
    /// `data-theme="dark"` on its root element uses that scheme.
    ///
    /// `:root` also declares `color-scheme: light dark`, and each `data-theme` the one scheme it
    /// chooses (CSS Color Adjustment Level 1, section 2.1), so that form controls, scroll bars and
    /// the page's canvas follow the same scheme as the variables.
    ///
    /// A name is written after `--`, so `"text-primary"` declares `--text-primary`.
    public static func override(_ variables: [(name: String, color: DarkModeColor)]) -> String {
        let light = declarations(variables, \.light, indent: "    ")
        let dark = declarations(variables, \.dark, indent: "    ")
        let nested = declarations(variables, \.dark, indent: "        ")
        return """
            :root {
                color-scheme: light dark;
            \(light)
            }

            @media (prefers-color-scheme: dark) {
                :root:not([data-theme="light"]) {
            \(nested)
                }
            }

            :root[data-theme="light"] {
                color-scheme: light;
            }

            :root[data-theme="dark"] {
                color-scheme: dark;
            \(dark)
            }
            """
    }

    private static func declarations(
        _ variables: [(name: String, color: DarkModeColor)],
        _ scheme: KeyPath<DarkModeColor, CSS_Standard::Color.Value>,
        indent: String
    ) -> String {
        variables
            .map { "\(indent)--\($0.name): \($0.color[keyPath: scheme].description);" }
            .joined(separator: "\n")
    }
}
