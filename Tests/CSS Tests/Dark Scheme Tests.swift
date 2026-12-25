import CSS
import Testing
import W3C_CSS_Color

@Suite
struct `Dark Scheme Tests` {

    static let pair = CSS.Color(light: .named(.black), dark: .named(.white))

    @Test
    func `a colour pair describes itself as a valid CSS value`() {
        #expect(Self.pair.description == "light-dark(black, white)")
        #expect(Self.pair.opacity(0.5).value.description.hasPrefix("light-dark(rgba(0, 0, 0, 0.5), "))
    }

    @Test(arguments: [("abc", "rgba(170, 187, 204, 0.5)"), ("#0a1b2c", "rgba(10, 27, 44, 0.5)")])
    func `a hex colour of three or six digits takes an opacity`(_ hex: String, _ written: String) {
        #expect(CSS.Color(.hex(W3C.CSS.HexColor(hex))).opacity(0.5).value.description == written)
    }
}
