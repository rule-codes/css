import CSS
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Selectors
public import W3C_CSS_Syntax
import W3C_CSS_Values
import W3C_CSS_Variables

extension DarkModeColor.Theme {

    public var stylesheet: Stylesheet {
        DarkModeColor.Theme.Stylesheet(theme: self)
    }
}

extension DarkModeColor.Theme {
    public struct Stylesheet: CustomStringConvertible {
        let theme: DarkModeColor.Theme
    }

    @available(*, deprecated, renamed: "Stylesheet")
    public typealias StyleSheet = Stylesheet
}

extension DarkModeColor.Theme.Stylesheet {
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
            (name: "color-off-black", color: theme.off.black),
            (name: "color-white", color: theme.white),
            (name: "color-off-white", color: theme.off.white),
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
            (name: "branding-primary-subtle", color: theme.branding.subtle.primary),
            (name: "branding-secondary-subtle", color: theme.branding.subtle.secondary),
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
            (name: "color-off-black-translucent", color: theme.off.black.opacity(0.2)),
            (name: "color-white-translucent", color: theme.white.opacity(0.2)),
            (name: "color-off-white-translucent", color: theme.off.white.opacity(0.2)),
        ]
    }
}

extension DarkModeColor.Theme.Stylesheet {
    /// The theme as a typed stylesheet: the custom properties and their colour scheme (see
    /// `override(_:)`), then a utility class for each text, background and border role.
    public var sheet: W3C.CSS.Stylesheet {
        W3C.CSS.Stylesheet {
            Self.override(variables)
            Self.utilities(
                W3C.CSS.Color.Property.self,
                prefix: "text",
                ["primary", "secondary", "tertiary", "link", "error", "success", "warning"]
            ) { .color(.variable($0)) }
            Self.utilities(
                W3C.CSS.BackgroundColor.self,
                prefix: "bg",
                variable: "background",
                ["primary", "secondary", "tertiary", "elevated", "error", "success", "warning"]
            ) { .color(.variable($0)) }
            Self.utilities(
                W3C.CSS.BorderColor.self,
                prefix: "border",
                ["primary", "secondary", "tertiary", "error", "success", "warning"]
            ) { .all(.variable($0)) }
        }
    }

    /// The stylesheet as CSSOM writes it, one rule a line. `W3C.CSS.Stylesheet.Formatter()` writes
    /// `sheet` in its shortest form.
    public var description: String {
        W3C.CSS.Stylesheet.Formatter.readable(sheet)
    }

    /// A class `.<prefix>-<role>` for each role, setting the property to `var(--<variable>-<role>)`.
    private static func utilities<P: W3C.CSS.Property>(
        _: P.Type,
        prefix: String,
        variable: String? = nil,
        _ roles: [String],
        _ value: (W3C.CSS.Variable<W3C.CSS.Color>) -> P
    ) -> [W3C.CSS.Rule] {
        roles.map { role in
            let name = W3C.CSS.Variable<W3C.CSS.Color>(W3C.CSSOM.DashedIdent((variable ?? prefix) + "-" + role))
            return .style(.class(prefix + "-" + role), [value(name).declaration])
        }
    }
}

extension DarkModeColor.Theme.Stylesheet {
    /// Declares each variable as a custom property whose value is `light-dark(light, dark)`
    /// (CSS Color Level 5, section 13), with the colour scheme that chooses between them.
    ///
    /// `:root` declares `color-scheme: light dark` (CSS Color Adjustment Level 1, section 2.1), so a
    /// page follows the system setting. A page that sets `data-theme="light"` or `data-theme="dark"`
    /// on its root element sets that one scheme. Because `light-dark()` follows the scheme of the
    /// element it is used on, the same choice reaches the custom properties, form controls, scroll
    /// bars, the page's canvas and every colour a view declares inline.
    ///
    /// A name is written after `--`, so `"text-primary"` declares `--text-primary`.
    public static func override(_ variables: [(name: String, color: DarkModeColor)]) -> [W3C.CSS.Rule] {
        let root = W3C.CSS.Selector.pseudo(.root)
        let scheme = { (value: W3C.CSS.ColorScheme) in value.declaration }
        return [
            .style(
                root,
                [scheme(.schemes([.light, .dark], override: .allowed))]
                    + variables.map {
                        W3C.CSS.Declaration(
                            name: .init(W3C.CSSOM.DashedIdent($0.name)),
                            value: $0.color.value.description
                        )
                    }
            ),
            .style(root.attribute("data-theme", .equal, "light"), [scheme(.light)]),
            .style(root.attribute("data-theme", .equal, "dark"), [scheme(.dark)]),
        ]
    }
}
