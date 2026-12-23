import CSS_HTML_Render
import Testing

@Suite
struct `WHATWG.HTML.Style.Named Tests` {
    @Test
    func `a named style carries its own name, not one of its type`() {
        #expect(WHATWG.HTML.Style.Named.property.isEmpty)
        #expect(WHATWG.HTML.Style.Named("gap", "16px").declaration.description == "gap:16px")
    }
}
