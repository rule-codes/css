import CSS
import CSS_HTML_Render
import CSS_Theming
import Testing
import W3C_CSS_Color
import W3C_CSS_Values
import WHATWG_HTML_Render
import WHATWG_HTML_Render_Test_Support

@Suite
struct `Color Adjustment Tests` {

    private let red = W3C.CSS.Color.named(.red)

    @Test
    func `one color named for both schemes is a single color`() {
        #expect(CSS.Color.color(red) == CSS.Color(red))
    }

    @Test
    func `a property adjusts its color and leaves a global keyword as it is`() {
        let color = W3C.CSS.Color.Property.color(red)
        #expect(color.opacity(0.5).description == W3C.CSS.Color.Property.color(red.opacity(0.5)).description)
        #expect(color.lighter(by: 0.5).description == W3C.CSS.Color.Property.color(red.lighter(by: 0.5)).description)
        let inherited = W3C.CSS.Color.Property.global(.inherit)
        #expect(inherited.opacity(0.5).description == "inherit")
        #expect(inherited.lighter().description == "inherit")
    }

    @Test
    func `the lightness of an hsl color moves toward white or black`() {
        let color = W3C.CSS.Color.hsl(120, 50, 40)
        #expect(color.adjustBrightness(by: 0.5) == .hsl(120, 50, 70))
        #expect(color.adjustBrightness(by: -0.5) == .hsl(120, 50, 20))
    }

    @Test
    func `a border takes the dark color of its pair`() throws {
        let border = CSS.Border(width: .px(1), color: CSS.Color(red))
        let html = try String(WHATWG.HTML.Document { tag("div").css.border(border) })
        #expect(html.contains("border:1px solid red"))
    }

    @Test
    func `a stylesheet border takes the light color of a pair`() {
        let rule = W3C.CSS.Rule(.class(Name.row)) { $0.border(width: .px(1), style: .solid, color: CSS.Color(red)) }
        #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{border:1px solid red}")
    }

    @Test
    func `a theme color left out takes the color it names`() {
        let a = CSS.Color(.named(.red))
        let b = CSS.Color(.named(.blue))
        let c = CSS.Color(.named(.green))
        let text = CSS.Theme.Text(
            primary: a,
            secondary: b,
            tertiary: a,
            link: c,
            button: a,
            error: a,
            success: a,
            warning: a,
            inverted: a,
            disabled: a
        )
        #expect([text.hover, text.neutral] == [c, b])
        #expect(text.info == c)
        let background = CSS.Theme.Background(
            primary: a,
            secondary: b,
            tertiary: a,
            elevated: a,
            grouped: a,
            selected: a,
            highlighted: c,
            button: a,
            error: a,
            success: a,
            warning: a
        )
        #expect([background.hover, background.info, background.neutral] == [a, c, b])
        let border = CSS.Theme.Border(
            primary: a,
            secondary: b,
            tertiary: a,
            selected: a,
            highlighted: c,
            button: a,
            error: a,
            success: a,
            warning: a
        )
        #expect([border.hover, border.info, border.neutral] == [c, c, b])
    }
}
