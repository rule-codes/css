import CSS_HTML_Render
import Testing
import W3C_CSS_Display

@Suite
struct `WHATWG.HTML.Style.Global Tests` {
    @Test
    func `a global style declares the keyword for the property of its type`() {
        let inherited = WHATWG.HTML.Style.Global<W3C.CSS.Display>(.inherit)
        #expect(WHATWG.HTML.Style.Global<W3C.CSS.Display>.property == "display")
        #expect(inherited.description == "inherit")
        #expect(WHATWG.HTML.Style.Global<W3C.CSS.Display>.global(.initial).description == "initial")
    }
}
