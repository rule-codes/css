import CSS_HTML_Render
import Testing
import W3C_CSS_Display

@Suite
struct `WHATWG.HTML.Style.Raw Tests` {
    @Test
    func `a raw style writes its text for the property of its type`() {
        let raw = WHATWG.HTML.Style.Raw<W3C.CSS.Display>("flex")
        #expect(WHATWG.HTML.Style.Raw<W3C.CSS.Display>.property == "display")
        #expect(raw.description == "flex")
        #expect(WHATWG.HTML.Style.Raw<W3C.CSS.Display>.global(.initial).description == "initial")
    }
}
