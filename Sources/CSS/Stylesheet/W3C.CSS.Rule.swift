import W3C_CSS
import W3C_CSS_Animations
public import W3C_CSS_Cascade
public import W3C_CSS_Containment
public import W3C_CSS_Media_Queries
import W3C_CSS_Selectors
public import W3C_CSS_Syntax
import W3C_CSS_Transitions

extension W3C.CSS.Rule {
    public static func keyframes(
        _ name: W3C.CSSOM.CustomIdent,
        @W3C.CSS.Stylesheet.Builder _ keyframes: () -> [W3C.CSS.Rule]
    ) -> Self {
        .keyframes(name, keyframes())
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
