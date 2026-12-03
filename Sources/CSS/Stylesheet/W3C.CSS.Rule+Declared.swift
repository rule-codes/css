public import CSS_HTML_Rendering
public import CSS_Standard
public import HTML_Rendering_Core

extension W3C.CSS.Rule {
    /// A style rule whose declarations are written with the same `.css` chain a view styles itself with.
    public init<Declarations: __CSSDeclared>(
        _ selectors: W3C.CSS.Selector...,
        declarations: (HTML.CSS<HTML.Empty>) -> Declarations
    ) {
        self = .style(.init(.init(selectors), declarations(HTML.Empty().css).declarations))
    }

    /// The `@keyframes` rule: a named animation whose keyframes are made with `keyframe`.
    public static func keyframes(
        _ name: W3C.CSSOM.CustomIdent,
        @W3C.CSS.Stylesheet.Builder _ keyframes: () -> [W3C.CSS.Rule]
    ) -> Self {
        .keyframes(name, keyframes())
    }

    /// One keyframe, declared with the same `.css` chain as a style rule.
    public static func keyframe<Declarations: __CSSDeclared>(
        _ selectors: W3C_CSS_Animations.Keyframes.KeyframeSelector...,
        declarations: (HTML.CSS<HTML.Empty>) -> Declarations
    ) -> Self {
        .keyframe(selectors, declarations(HTML.Empty().css).declarations)
    }

    /// A conditional group rule: the rules hold where the media query does.
    public static func media(
        _ query: W3C_CSS_MediaQueries.Media,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(query, rules()))
    }

    /// A conditional group rule: the rules hold where the browser supports the condition.
    public static func supports(
        _ condition: W3C_CSS_Cascade.Supports,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(condition, rules()))
    }

    /// A conditional group rule: the rules hold where the nearest matching container meets the query.
    public static func container(
        _ query: W3C_CSS_Containment.Container,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(query, rules()))
    }

    /// A cascade layer block: the rules go into the named layer, or into an anonymous one.
    public static func layer(
        _ layer: W3C_CSS_Cascade.Layer = .anonymous,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(layer, rules()))
    }

    /// A scoped style rule block: the rules match only between the scope's roots and its limits.
    public static func scope(
        _ scope: W3C_CSS_Syntax.Scope,
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(scope, rules()))
    }

    /// The styles an element starts from when it is first rendered, so a transition can run from them.
    public static func startingStyle(
        @W3C.CSS.Stylesheet.Builder _ rules: () -> [W3C.CSS.Rule]
    ) -> Self {
        .at(.init(W3C_CSS_Transitions.StartingStyle(), rules()))
    }
}
