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
        let colors = Self.colors.map { (name: $0.name, color: $0.color(theme)) }
        return colors
            + Self.roles.map { (name: $0.name, color: $0.color(theme)) }
            + colors.map { (name: "\($0.name)-translucent", color: $0.color.opacity(0.2)) }
    }

    private static var colors: [(name: String, color: (CSS.Theme) -> CSS.Color)] {
        [
            (name: "color-gray", color: { $0.gray }),
            (name: "color-blue", color: { $0.blue }),
            (name: "color-green", color: { $0.green }),
            (name: "color-purple", color: { $0.purple }),
            (name: "color-red", color: { $0.red }),
            (name: "color-yellow", color: { $0.yellow }),
            (name: "color-orange", color: { $0.orange }),
            (name: "color-teal", color: { $0.teal }),
            (name: "color-cyan", color: { $0.cyan }),
            (name: "color-pink", color: { $0.pink }),
            (name: "color-brown", color: { $0.brown }),
            (name: "color-black", color: { $0.black }),
            (name: "color-off-black", color: { $0.off.black }),
            (name: "color-white", color: { $0.white }),
            (name: "color-off-white", color: { $0.off.white }),
        ]
    }

    private static var roles: [(name: String, color: (CSS.Theme) -> CSS.Color)] {
        [
            (name: "text-primary", color: { $0.text.primary }),
            (name: "text-secondary", color: { $0.text.secondary }),
            (name: "text-tertiary", color: { $0.text.tertiary }),
            (name: "text-link", color: { $0.text.link }),
            (name: "text-button", color: { $0.text.button }),
            (name: "text-error", color: { $0.text.error }),
            (name: "text-success", color: { $0.text.success }),
            (name: "text-warning", color: { $0.text.warning }),
            (name: "text-disabled", color: { $0.text.disabled }),
            (name: "background-primary", color: { $0.background.primary }),
            (name: "background-secondary", color: { $0.background.secondary }),
            (name: "background-tertiary", color: { $0.background.tertiary }),
            (name: "background-elevated", color: { $0.background.elevated }),
            (name: "background-grouped", color: { $0.background.grouped }),
            (name: "background-selected", color: { $0.background.selected }),
            (name: "background-highlighted", color: { $0.background.highlighted }),
            (name: "background-button", color: { $0.background.button }),
            (name: "background-error", color: { $0.background.error }),
            (name: "background-success", color: { $0.background.success }),
            (name: "background-warning", color: { $0.background.warning }),
            (name: "background-info", color: { $0.background.info }),
            (name: "border-primary", color: { $0.border.primary }),
            (name: "border-secondary", color: { $0.border.secondary }),
            (name: "border-tertiary", color: { $0.border.tertiary }),
            (name: "border-selected", color: { $0.border.selected }),
            (name: "border-highlighted", color: { $0.border.highlighted }),
            (name: "border-button", color: { $0.border.button }),
            (name: "border-error", color: { $0.border.error }),
            (name: "border-success", color: { $0.border.success }),
            (name: "border-warning", color: { $0.border.warning }),
            (name: "border-info", color: { $0.border.info }),
            (name: "branding-primary", color: { $0.branding.primary }),
            (name: "branding-secondary", color: { $0.branding.secondary }),
            (name: "branding-accent", color: { $0.branding.accent }),
            (name: "branding-primary-subtle", color: { $0.branding.subtle.primary }),
            (name: "branding-secondary-subtle", color: { $0.branding.subtle.secondary }),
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
