import CSS
import W3C_CSS
import W3C_CSS_Backgrounds
import W3C_CSS_Color
import W3C_CSS_Selectors
public import W3C_CSS_Syntax
import W3C_CSS_Values
import W3C_CSS_Variables

extension CSS.Theme {
    public var stylesheet: Stylesheet {
        CSS.Theme.Stylesheet(theme: self)
    }
}

extension CSS.Theme {
    @frozen public struct Stylesheet: CustomStringConvertible {
        let theme: CSS.Theme
    }
}

extension CSS.Theme.Stylesheet {
    public var variables: [(name: String, color: CSS.Color)] {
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

extension CSS.Theme.Stylesheet {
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

    public var description: String {
        W3C.CSS.Stylesheet.Formatter.readable(sheet)
    }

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

extension CSS.Theme.Stylesheet {
    public static func override(_ variables: [(name: String, color: CSS.Color)]) -> [W3C.CSS.Rule] {
        let root = W3C.CSS.Selector.pseudo(.root)
        var declarations: [W3C.CSS.Declaration] = []
        declarations.reserveCapacity(variables.count + 1)
        declarations.append(W3C.CSS.ColorScheme.schemes([.light, .dark], override: .allowed).declaration)
        for variable in variables {
            declarations.append(
                W3C.CSS.Declaration(
                    name: .init(W3C.CSSOM.DashedIdent(variable.name)),
                    value: variable.color.value.description
                )
            )
        }
        return [
            .style(root, declarations),
            .style(root.attribute("data-theme", .equal, "light"), [W3C.CSS.ColorScheme.light.declaration]),
            .style(root.attribute("data-theme", .equal, "dark"), [W3C.CSS.ColorScheme.dark.declaration]),
        ]
    }
}

extension CSS.Theme.Stylesheet: Swift.Equatable {}
extension CSS.Theme.Stylesheet: Swift.Hashable {}
