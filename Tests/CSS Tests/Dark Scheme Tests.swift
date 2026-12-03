import CSS
import CSS_Test_Support
import Testing

enum `Dark Scheme Tests` {}

extension `Dark Scheme Tests` {
    @Suite
    struct `Joining The Enclosing Media Query` {

        func joined(_ enclosing: String?) -> String {
            HTML.AtRule.darkScheme(within: enclosing.map { HTML.AtRule(rawValue: $0) }).rawValue
        }

        @Test
        func `with no enclosing rule the dark query stands alone`() {
            #expect(joined(nil) == "@media (prefers-color-scheme: dark)")
        }

        @Test
        func `a media type leads, so the dark condition comes after it`() {
            #expect(joined("@media print") == "@media print and (prefers-color-scheme: dark)")
            #expect(
                joined("@media only screen and (min-width: 832px)")
                    == "@media only screen and (min-width: 832px) and (prefers-color-scheme: dark)"
            )
        }

        @Test
        func `each query of a list gets the dark condition`() {
            #expect(
                joined("@media print, (min-resolution: 2dppx)")
                    == "@media print and (prefers-color-scheme: dark), (min-resolution: 2dppx) and (prefers-color-scheme: dark)"
            )
        }

        @Test
        func `a condition with or, or one that starts with not, is put in parentheses`() {
            #expect(
                joined("@media (hover: hover) or (pointer: fine)")
                    == "@media ((hover: hover) or (pointer: fine)) and (prefers-color-scheme: dark)"
            )
            #expect(
                joined("@media not (hover: hover)")
                    == "@media (not (hover: hover)) and (prefers-color-scheme: dark)"
            )
        }

        @Test
        func `an enclosing rule that is not media leaves the dark query alone`() {
            #expect(joined("@supports (display: grid)") == "@media (prefers-color-scheme: dark)")
        }
    }
}

extension `Dark Scheme Tests` {
    @Suite
    struct `Rendering Inside A Media Query` {

        @Test
        func `a colour pair inside print keeps print for its dark value`() throws {
            let html = try String(
                HTML.Document {
                    tag("p").css.media(.print) {
                        $0.color(DarkModeColor(light: .named(.black), dark: .named(.white)))
                    }
                }
            )
            #expect(html.contains("@media print and (prefers-color-scheme: dark)"))
            #expect(!html.contains("(prefers-color-scheme: dark) and print"))
        }

        @Test
        func `a border pair inside a breakpoint keeps the breakpoint for its dark value`() throws {
            let html = try String(
                HTML.Document {
                    tag("p").css.media(.desktop) {
                        $0.border(width: .px(1), color: DarkModeColor(light: .named(.black), dark: .named(.white)))
                    }
                }
            )
            #expect(html.contains("@media only screen and (min-width: 832px) and (prefers-color-scheme: dark)"))
        }

        @Test
        func `a single colour declares one value and no dark rule`() throws {
            let html = try String(HTML.Document { tag("p").css.color(DarkModeColor(.named(.black))) })
            #expect(!html.contains("prefers-color-scheme"))
        }
    }
}

extension `Dark Scheme Tests` {
    @Suite
    struct `Media Presets` {

        @Test
        func `retina is the standard resolution query`() {
            #expect(HTML.AtRule.Media.retina.rawValue == "@media (min-resolution: 2dppx)")
        }

        @Test
        func `the presets are the typed media queries, written the same`() {
            #expect(HTML.AtRule.Media.desktop.rawValue == "@media only screen and (min-width: 832px)")
            #expect(
                HTML.AtRule.Media.tablet.rawValue
                    == "@media only screen and (min-width: 768px) and (max-width: 1024px)"
            )
            #expect(HTML.AtRule.Media.dark.rawValue == "@media (prefers-color-scheme: dark)")
        }
    }
}

extension `Dark Scheme Tests` {
    @Suite
    struct `List Style Reset` {

        @Test
        func `reset removes the indent on the side the list starts`() throws {
            let rule = W3C.CSS.Rule(.type("ul")) { $0.listStyle(.reset) }
            #expect(W3C.CSS.Stylesheet.Formatter()(rule) == "ul{list-style:none;padding-inline-start:0px}")
        }
    }
}
