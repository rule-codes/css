public import CSS_HTML_Render
import W3C_CSS
public import W3C_CSS_Animations
public import W3C_CSS_Cascade
public import W3C_CSS_Containment
public import W3C_CSS_Media_Queries
public import W3C_CSS_Selectors
public import W3C_CSS_Syntax
import W3C_CSS_Transitions
import WHATWG_HTML_Render

extension W3C.CSS.Rule {
    public init<Declarations: W3C.CSS.HTML.Render.Declared>(
        _ selectors: W3C.CSS.Selector...,
        declarations: (WHATWG.HTML.CSS<WHATWG.HTML.Empty>) -> Declarations
    ) {
        let declared = declarations(WHATWG.HTML.Empty().css).declared
        self = .style(
            .init(
                .init(selectors),
                declared.filter(\.isContextFree).map(\.declaration),
                rules: Self.nested(declared.filter { !$0.isContextFree })
            )
        )
    }

    static func nested(_ declared: [WHATWG.HTML.Style.Declared]) -> [W3C.CSS.Rule] {
        struct Context: Hashable {
            let atRule: WHATWG.HTML.Style.Rule.At?
            let selector: WHATWG.HTML.Selector?
            let pseudo: WHATWG.HTML.Pseudo?
        }
        var groups: [(context: Context, declarations: [W3C.CSS.Declaration])] = []
        var indices: [Context: Int] = [:]
        for item in declared {
            let context = Context(atRule: item.atRule, selector: item.selector, pseudo: item.pseudo)
            if let index = indices[context] {
                groups[index].declarations.append(item.declaration)
            } else {
                indices[context] = groups.count
                groups.append((context, [item.declaration]))
            }
        }
        return groups.map { context, declarations in
            let qualified: W3C.CSS.Rule = .qualified(
                .init(
                    (context.selector.map { String($0) + " " } ?? "") + "&" + (context.pseudo.map { String($0) } ?? ""),
                    declarations
                )
            )
            guard let atRule = context.atRule else { return qualified }
            let (name, prelude) = Self.head(atRule)
            let isUnqualified = context.selector == nil && context.pseudo == nil
            return .at(.init(name, prelude, isUnqualified ? .declarations(declarations) : .rules([qualified])))
        }
    }

    static func head(_ atRule: WHATWG.HTML.Style.Rule.At) -> (name: String, prelude: String) {
        if let media = atRule.media { return (W3C.CSS.Media.identifier, media.prelude) }
        let raw = String(atRule)
        let text = raw.drop(while: { $0 == "@" })
        let name = text.prefix(while: { $0 != " " })
        return (String(name), String(text.dropFirst(name.count).drop(while: { $0 == " " })))
    }

    public static func keyframes(
        _ name: W3C.CSSOM.CustomIdent,
        @W3C.CSS.Stylesheet.Builder _ keyframes: () -> [W3C.CSS.Rule]
    ) -> Self {
        .keyframes(name, keyframes())
    }

    public static func keyframe<Declarations: W3C.CSS.HTML.Render.Declared>(
        _ selectors: W3C.CSS.Keyframes.KeyframeSelector...,
        declarations: (WHATWG.HTML.CSS<WHATWG.HTML.Empty>) -> Declarations
    ) -> Self {
        .keyframe(selectors, declarations(WHATWG.HTML.Empty().css).declared.filter(\.isContextFree).map(\.declaration))
    }

    public static func media(
        _ query: W3C.CSS.Media,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(query, rules()))
    }

    public static func supports(
        _ condition: W3C.CSS.Supports,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(condition, rules()))
    }

    public static func container(
        _ query: W3C.CSS.Container,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(query, rules()))
    }

    public static func layer(
        _ layer: W3C.CSS.Layer = .anonymous,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(layer, rules()))
    }

    public static func scope(
        _ scope: W3C.CSS.Rule.Scope,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(scope, rules()))
    }

    public static func startingStyle(
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(W3C.CSS.StartingStyle(), rules()))
    }
}
