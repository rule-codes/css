import CSS
import Testing
import W3C_CSS_Animations
import W3C_CSS_Cascade
import W3C_CSS_Display
import W3C_CSS_Fonts
import W3C_CSS_Syntax
import W3C_CSS_Transitions
import W3C_CSS_Values

@Suite
struct `W3C.CSS.Stylesheet.Builder Tests` {

    enum Name: String {
        case row
        case label
    }

    static func rule(_ selector: W3C.CSS.Selector, _ name: W3C.CSS.Declaration.Name, _ value: String) -> W3C.CSS.Rule {
        .style(.init(.init([selector]), [W3C.CSS.Declaration(name: name, value: value)]))
    }

    private let write = W3C.CSS.Stylesheet.Formatter()

    @Test
    func `a stylesheet takes a list of rules, a whole stylesheet and a descriptor rule`() {
        let row = Self.rule(.class(Name.row), "opacity", "0")
        let inner = W3C.CSS.Stylesheet { Self.rule(.class(Name.label), "opacity", "1") }
        let sheet = W3C.CSS.Stylesheet {
            [row, row]
            inner
            W3C.CSS.StartingStyle()
        }
        #expect(sheet.rules.count == 4)
        #expect(write(sheet).hasPrefix(".row{opacity:0}.row{opacity:0}.label{opacity:1}@starting-style"))
    }

    @Test
    func `a stylesheet takes keyframes and font feature values as rules`() {
        let sheet = W3C.CSS.Stylesheet {
            W3C.CSS.Keyframes("fade")
            W3C.CSS.FontFeatureValues("serif")
        }
        #expect(write(sheet).hasPrefix("@keyframes fade"))
        #expect(write(sheet).contains("@font-feature-values"))
    }

    @Test(arguments: [true, false])
    func `a stylesheet takes the branch chosen and leaves out a condition that does not hold`(wide: Bool) {
        let sheet = W3C.CSS.Stylesheet {
            if wide {
                Self.rule(.class(Name.row), "opacity", "1")
            } else {
                Self.rule(.class(Name.label), "opacity", "1")
            }
            if !wide {
                Self.rule(.class(Name.row), "opacity", "0")
            }
        }
        #expect(write(sheet) == (wide ? ".row{opacity:1}" : ".label{opacity:1}.row{opacity:0}"))
    }

    @Test
    func `a supports rule holds its rules under the condition`() {
        let rule = W3C.CSS.Rule.supports(.property("display", "grid")) {
            Self.rule(.class(Name.row), "display", "grid")
        }
        #expect(write(rule) == "@supports (display: grid){.row{display:grid}}")
    }
}
