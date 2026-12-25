import CSS
import CSS_Theming
import Testing
import W3C_CSS_Color
import W3C_CSS_Values

@Suite
struct `CSS.Border Tests` {

    @Test
    func `a border holds what it is given and is solid where no style is named`() {
        let plain = CSS.Border()
        #expect(plain.style == .solid)
        #expect(plain.sides == nil && plain.width == nil && plain.color == nil)

        let color = CSS.Color(.named(.red))
        let border = CSS.Border(sides: [.top], width: .medium, style: .dashed, color: color)
        #expect(border.sides == [.top])
        #expect(border.width == .medium)
        #expect(border.style == .dashed)
        #expect(border.color == color)
    }
}
