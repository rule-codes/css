public import CSS_HTML_Rendering
import HTML_Render
import W3C_CSS
public import W3C_CSS_Animations
public import W3C_CSS_Cascade
public import W3C_CSS_Containment
public import W3C_CSS_Media_Queries
public import W3C_CSS_Selectors
public import W3C_CSS_Syntax
import W3C_CSS_Transitions

extension W3C.CSS.Rule {
    /// A style rule whose declarations are written with the same `.css` chain a view styles itself with.
    ///
    /// A declaration written under a modifier keeps it, as a rule nested in this one (CSS Nesting
    /// Module Level 1): `.hover { }` gives `&:hover { }`, `.media(.print) { }` gives
    /// `@media print { }`, and a modifier inside another gives the one nested in the other. The
    /// declarations of one modifier share one nested rule, in the order the modifiers are first written.
    public init<Declarations: __CSSDeclared>(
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

    /// One nested rule for each context the declarations were written in.
    static func nested(_ declared: [WHATWG.HTML.Style.Declared]) -> [W3C.CSS.Rule] {
        struct Context: Hashable {
            let atRule: WHATWG.HTML.AtRule?
            let selector: WHATWG.HTML.Selector?
            let pseudo: WHATWG.HTML.Pseudo?
        }
        var order: [Context] = []
        var groups: [Context: [W3C.CSS.Declaration]] = [:]
        for item in declared {
            let context = Context(atRule: item.atRule, selector: item.selector, pseudo: item.pseudo)
            if groups[context] == nil { order.append(context) }
            groups[context, default: []].append(item.declaration)
        }
        return order.map { context in
            let declarations = groups[context] ?? []
            let style: W3C.CSS.Rule? =
                context.selector == nil && context.pseudo == nil
                ? nil
                : .qualified(
                    .init(
                        (context.selector.map { String($0) + " " } ?? "") + "&" + (context.pseudo.map { String($0) } ?? ""),
                        declarations
                    )
                )
            guard let atRule = context.atRule else { return style ?? .style(.nesting, declarations) }
            let (name, prelude) = Self.head(atRule)
            return .at(.init(name, prelude, style.map { .rules([$0]) } ?? .declarations(declarations)))
        }
    }

    /// An at-rule's name and prelude: `@media print` is `media` and `print`.
    static func head(_ atRule: WHATWG.HTML.AtRule) -> (name: String, prelude: String) {
        if let media = atRule.media { return (W3C.CSS.Media.identifier, media.prelude) }
        let raw = String(atRule)
        let text = raw.drop(while: { $0 == "@" })
        let name = text.prefix(while: { $0 != " " })
        return (String(name), String(text.dropFirst(name.count).drop(while: { $0 == " " })))
    }

    /// The `@keyframes` rule: a named animation whose keyframes are made with `keyframe`.
    public static func keyframes(
        _ name: W3C.CSSOM.CustomIdent,
        @W3C.CSS.Stylesheet.Builder _ keyframes: () -> [W3C.CSS.Rule]
    ) -> Self {
        .keyframes(name, keyframes())
    }

    /// One keyframe, declared with the same `.css` chain as a style rule. A keyframe cannot hold
    /// nested rules, so a declaration written under a modifier is left out.
    public static func keyframe<Declarations: __CSSDeclared>(
        _ selectors: W3C.CSS.Keyframes.KeyframeSelector...,
        declarations: (WHATWG.HTML.CSS<WHATWG.HTML.Empty>) -> Declarations
    ) -> Self {
        .keyframe(selectors, declarations(WHATWG.HTML.Empty().css).declared.filter(\.isContextFree).map(\.declaration))
    }

    /// A conditional group rule: the rules hold where the media query does.
    public static func media(
        _ query: W3C.CSS.Media,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(query, rules()))
    }

    /// A conditional group rule: the rules hold where the browser supports the condition.
    public static func supports(
        _ condition: W3C.CSS.Supports,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(condition, rules()))
    }

    /// A conditional group rule: the rules hold where the nearest matching container meets the query.
    public static func container(
        _ query: W3C.CSS.Container,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(query, rules()))
    }

    /// A cascade layer block: the rules go into the named layer, or into an anonymous one.
    public static func layer(
        _ layer: W3C.CSS.Layer = .anonymous,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(layer, rules()))
    }

    /// A scoped style rule block: the rules match only between the scope's roots and its limits.
    public static func scope(
        _ scope: W3C.CSS.Rule.Scope,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(scope, rules()))
    }

    /// The styles an element starts from when it is first rendered, so a transition can run from them.
    public static func startingStyle(
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(W3C.CSS.StartingStyle(), rules()))
    }
}
