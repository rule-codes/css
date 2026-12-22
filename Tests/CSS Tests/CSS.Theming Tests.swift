import CSS
import CSS_Theming
import Testing
import W3C_CSS_Color
import W3C_CSS_Values
import WHATWG_HTML_Render
import WHATWG_HTML_Render_Test_Support

@testable import CSS_HTML_Render

private func missing(_ view: some WHATWG.HTML.View, _ declarations: [String]) throws -> [String] {
    let html = try String(WHATWG.HTML.Document { view })
    return declarations.filter { !html.contains($0) }
}

@Suite
struct `CSS.Theming Tests` {

    @Test
    func `each named font is the one of the current defaults`() {
        var defaults = CSS.Font.Defaults.default
        defaults.body = defaults.jumbo

        CSS.Font.Defaults.with(defaults) {
            let named: [CSS.Font] = [
                .jumbo, .huge, .large, .title, .title2, .title3, .headline, .subheadline, .body, .callout, .caption, .caption2,
                .footnote,
            ]
            let held = [
                defaults.jumbo, defaults.huge, defaults.large, defaults.title, defaults.title2, defaults.title3,
                defaults.headline, defaults.subheadline, defaults.body, defaults.callout, defaults.caption, defaults.caption2,
                defaults.footnote,
            ]

            #expect(named == held)
            #expect(CSS.Font.body(.small) == defaults.caption)
            #expect(CSS.Font.body(.regular) == defaults.jumbo)
        }
    }

    @Test
    func `the font modifier declares every part of the font`() throws {
        let view = WHATWG.HTML.Empty().css.font(.body)

        #expect(try missing(view, ["font-family:", "font-size:1rem", "font-weight:", "line-height:1.5"]) == [])
    }

    @Test
    func `the theme's colors are read from the theme in scope`() {
        var theme = CSS.Theme.current
        theme.black = CSS.Color(.red)

        CSS.Theme.with(theme) {
            #expect(CSS.Color.theme == theme)
            #expect(CSS.Color.black == CSS.Color(.red))
            #expect(CSS.Color.white == theme.white)
            #expect(CSS.Color.off == theme.off)
            #expect(CSS.Color.neutral == theme.neutral)
            #expect(CSS.Color.info == theme.info)
        }
    }

    @Test
    func `theming puts its font and theme in scope for an operation and no longer`() async {
        let jumbo = CSS.Font.Defaults.default.jumbo
        let body = CSS.Font.body

        let within = CSS.Theming.with({ $0.font.body = jumbo }, operation: { CSS.Font.body })
        let awaited = await CSS.Theming.with(
            { $0.font.body = jumbo },
            operation: { () async -> CSS.Font in CSS.Font.body }
        )

        #expect(within == jumbo)
        #expect(awaited == jumbo)
        #expect(CSS.Font.body == body)
    }

    @Test
    func `a border on some sides declares each of them`() throws {
        let css = WHATWG.HTML.Empty().css
        let all = css.border(width: .px(1), color: CSS.Color(.red))
        let some = css.border([.top, .left], width: .px(1))

        #expect(try missing(all, ["border:1px solid"]) == [])
        #expect(try missing(some, ["border-top:1px solid", "border-left:1px solid"]) == [])
    }
}
