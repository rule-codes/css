import CSS
import CSS_HTML_Render
import Testing
import W3C_CSS_Animations
import W3C_CSS_Cascade
import W3C_CSS_Display
import W3C_CSS_Fonts
import W3C_CSS_Syntax
import W3C_CSS_Transitions
import W3C_CSS_Values
import WHATWG_HTML_Render

@Suite
struct `W3C.CSS.Stylesheet.Builder Tests` {

    private let write = W3C.CSS.Stylesheet.Formatter()

    @Test
    func `a stylesheet takes a list of rules, a whole stylesheet and a descriptor rule`() {
        let row = W3C.CSS.Rule(.class(Name.row)) { $0.opacity(0) }
        let inner = W3C.CSS.Stylesheet { W3C.CSS.Rule(.class(Name.label)) { $0.opacity(1) } }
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
                W3C.CSS.Rule(.class(Name.row)) { $0.opacity(1) }
            } else {
                W3C.CSS.Rule(.class(Name.label)) { $0.opacity(1) }
            }
            if !wide {
                W3C.CSS.Rule(.class(Name.row)) { $0.opacity(0) }
            }
        }
        #expect(write(sheet) == (wide ? ".row{opacity:1}" : ".label{opacity:1}.row{opacity:0}"))
    }

    @Test
    func `a supports rule holds its rules under the condition`() {
        let rule = W3C.CSS.Rule.supports(.property("display", "grid")) {
            W3C.CSS.Rule(.class(Name.row)) { $0.display(.grid) }
        }
        #expect(write(rule) == "@supports (display: grid){.row{display:grid}}")
    }

    @Test
    func `a declaration under a selector or a media query nests in the rule`() {
        let rule = W3C.CSS.Rule(.class(Name.row)) {
            $0.selector("li") { $0.opacity(1).display(.none) }
                .media(.print) { $0.hover { $0.opacity(0) } }
        }
        let css = write(rule)
        #expect(css.contains("li &{opacity:1;display:none}"))
        #expect(css.contains("@media print{&:hover{opacity:0}}"))
    }

    @Test
    func `an at-rule that is no media query keeps its name and prelude`() {
        let supports = WHATWG.HTML.Style.Rule.At(rawValue: "@supports (display: grid)")
        let rule = W3C.CSS.Rule(.class(Name.row)) { css in
            WHATWG.HTML.Style.Rule.Context.$current.withValue(.init(atRule: supports)) {
                css.display(.grid)
            }
        }
        #expect(write(rule).contains("@supports (display: grid){display:grid}"))
    }
}
