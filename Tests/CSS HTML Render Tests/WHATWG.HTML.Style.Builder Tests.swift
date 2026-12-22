import CSS_HTML_Render
import Testing
import W3C_CSS_Color
import W3C_CSS_Display
import W3C_CSS_Values
import WHATWG_HTML_Render
import WHATWG_HTML_Render_Test_Support

@WHATWG.HTML.Style.Builder
private func styled(
    _ css: WHATWG.HTML.CSS<WHATWG.HTML.Empty>,
    hidden: Bool?,
    displays: [W3C.CSS.Display]
) -> WHATWG.HTML.CSS<some WHATWG.HTML.View> {
    css.display(.flex)
    css.opacity(0)
    if let hidden, hidden {
        css.display(.none)
    }
    for display in displays {
        css.display(display)
    }
}

@Suite
struct `WHATWG.HTML.Style.Builder Tests` {

    @Test
    func `a style builder renders every part it takes`() throws {
        let css = WHATWG.HTML.Empty().css
        let html = try String(WHATWG.HTML.Document { styled(css, hidden: true, displays: [.block]) })
        #expect(html.contains("display:flex"))
        #expect(html.contains("display:none"))
        #expect(html.contains("display:block"))
        let without = try String(WHATWG.HTML.Document { styled(css, hidden: nil, displays: []) })
        #expect(!without.contains("display:none"))
    }

    @Test
    func `a global keyword can be declared for any property`() throws {
        let html = try String(WHATWG.HTML.Document { tag("div").inlineStyle(W3C.CSS.Display.self, .inherit) })
        #expect(html.contains("display:inherit"))
        #expect(WHATWG.HTML.Style.Global<W3C.CSS.Display>.global(.initial).description == "initial")
        #expect(WHATWG.HTML.Style.Global<W3C.CSS.Display>.property == "display")
    }

    @Test
    func `a raw value and a named one take a global keyword as their value`() {
        #expect(WHATWG.HTML.Style.Raw<W3C.CSS.Display>.global(.initial).description == "initial")
        #expect(WHATWG.HTML.Style.Named.global(.initial).description == "initial")
        #expect(WHATWG.HTML.Style.Named.property.isEmpty)
    }
}
