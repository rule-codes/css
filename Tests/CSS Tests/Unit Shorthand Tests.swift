import CSS
import Testing

@Suite struct `Unit Shorthand Tests` {
    @Test(arguments: [
        (10.px, "10px"),
        (2.em, "2em"),
        (1.rem, "1rem"),
        (50.vw, "50vw"),
        (1.vh, "1vh"),
        (1.cm, "1cm"),
        (1.mm, "1mm"),
        (1.in, "1in"),
        (1.pt, "1pt"),
        (1.pc, "1pc"),
        (1.ex, "1ex"),
        (1.ch, "1ch"),
        (1.lh, "1lh"),
        (1.vmin, "1vmin"),
        (1.vmax, "1vmax"),
        (3.q, "3q"),
        (1.cap, "1cap"),
        (1.ic, "1ic"),
        (1.rlh, "1rlh"),
    ])
    func `an integer names a length in its unit`(length: W3C.CSS.Length, text: Swift.String) {
        #expect(length.description == text)
    }

    @Test(arguments: [
        (10.5.px, "10.5px"),
        (1.5.em, "1.5em"),
        (2.0.rem, "2rem"),
        (50.5.vw, "50.5vw"),
        (100.0.vh, "100vh"),
        (2.25.cm, "2.25cm"),
        (5.0.mm, "5mm"),
        (1.0.in, "1in"),
        (12.0.pt, "12pt"),
        (2.0.pc, "2pc"),
        (3.0.ex, "3ex"),
        (4.0.ch, "4ch"),
        (3.0.lh, "3lh"),
        (10.0.vmin, "10vmin"),
        (90.0.vmax, "90vmax"),
        (3.75.q, "3.75q"),
        (2.0.cap, "2cap"),
        (1.5.ic, "1.5ic"),
        (1.5.rlh, "1.5rlh"),
    ])
    func `a number with a fraction names a length in its unit`(length: W3C.CSS.Length, text: Swift.String) {
        #expect(length.description == text)
    }

    @Test func `a number names a percentage`() {
        #expect(40.percent == .literal(40))
        #expect(2.5.percentage == .literal(2.5))
        #expect(12.5.percent.description == "12.5%")
    }
}
