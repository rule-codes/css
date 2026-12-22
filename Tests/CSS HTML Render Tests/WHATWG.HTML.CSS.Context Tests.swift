import CSS_HTML_Render
import Testing
import W3C_CSS_Display
import W3C_CSS_Media_Queries
import WHATWG_HTML_Render_Test_Support

@Suite
struct `WHATWG.HTML.CSS.Context Tests` {

    @Test
    func `each pseudo-class helper declares under its pseudo-class`() {
        let css = WHATWG.HTML.Empty().css
        var declared: [WHATWG.HTML.Pseudo?] = []
        declared += css.focus { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.active { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.disabled { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.visited { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.firstChild { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.lastChild { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.checked { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.placeholderShown { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.before { $0.display(.none) }.declared.map(\.pseudo)
        declared += css.after { $0.display(.none) }.declared.map(\.pseudo)

        #expect(
            declared == [
                .focus, .active, .disabled, .visited, .firstChild, .lastChild, .checked, .placeholderShown, .before, .after,
            ]
        )
    }

    @Test
    func `each media helper declares under its media query`() {
        let css = WHATWG.HTML.Empty().css
        let shorthands = [
            css.light { $0.display(.none) }.declared,
            css.screen { $0.display(.none) }.declared,
            css.desktop { $0.display(.none) }.declared,
            css.mobile { $0.display(.none) }.declared,
        ]
        let queries = [
            css.media(.prefersColorScheme(.light)) { $0.display(.none) }.declared,
            css.media(.screen) { $0.display(.none) }.declared,
            css.media(.desktop) { $0.display(.none) }.declared,
            css.media(.mobile) { $0.display(.none) }.declared,
        ]

        #expect(shorthands == queries)
        #expect(Set(shorthands.compactMap { $0.first?.atRule }).count == 4)
    }

    @Test
    func `a property after a value declares again under the pseudo-class or scheme named`() {
        let css = WHATWG.HTML.Empty().css
        let block = css.display(.block)
        let none = W3C.CSS.Display.none
        let pseudo = [declared(block.hover(none)), declared(block.focus(none)), declared(block.active(none))]
        let scheme = [declared(block.dark(none)), declared(block.light(none))]

        #expect(pseudo.map { $0?.map(\.pseudo) } == [[nil, .hover], [nil, .focus], [nil, .active]])
        #expect(scheme.map { $0?.map(\.declaration.description) } == [["display:block", "display:none"], ["display:block", "display:none"]])
    }

    private func declared(_ view: some WHATWG.HTML.View) -> [WHATWG.HTML.Style.Declared]? {
        (view as? any W3C.CSS.HTML.Render.Declared)?.declared
    }
}
