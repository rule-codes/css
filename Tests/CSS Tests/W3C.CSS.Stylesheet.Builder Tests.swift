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

extension `W3C.CSS.Stylesheet.Builder Tests` {

    @Test
    func `a keyframes rule holds its frames under the name`() {
        let rule = W3C.CSS.Rule.keyframes("fade") {
            W3C.CSS.Rule.qualified(.init("from", [W3C.CSS.Declaration(name: "opacity", value: "0")]))
        }
        #expect(write(rule) == "@keyframes fade{from{opacity:0}}")
    }

    @Test
    func `a grouping rule holds its rules under its condition`() {
        let row = Self.rule(.class(Name.row), "opacity", "1")
        #expect(write(W3C.CSS.Rule.media(.print) { row }) == "@media print{.row{opacity:1}}")
        #expect(
            write(W3C.CSS.Rule.container(.width(name: "card", .greaterThan(.length(.px(400))))) { row })
                == "@container card (width > 400px){.row{opacity:1}}"
        )
        #expect(write(W3C.CSS.Rule.layer(.init("base")) { row }) == "@layer base{.row{opacity:1}}")
        #expect(write(W3C.CSS.Rule.scope(.init(.init([.class(Name.label)]))) { row }) == "@scope (.label){.row{opacity:1}}")
        #expect(write(W3C.CSS.Rule.startingStyle { row }) == "@starting-style{.row{opacity:1}}")
    }

    @Test
    func `a stylesheet takes each statement rule and puts them in the order CSS asks for`() {
        let sheet = W3C.CSS.Stylesheet {
            Self.rule(.class(Name.row), "opacity", "1")
            W3C.CSS.Namespace(uri: "http://www.w3.org/2000/svg")
            W3C.CSS.Import(url: "base.css")
            W3C.CSS.Layer("base")
            W3C.CSS.CharSet("UTF-8")
        }
        #expect(
            write(sheet)
                == #"@charset "UTF-8";@import url("base.css");@namespace url("http://www.w3.org/2000/svg");.row{opacity:1}@layer base;"#
        )
    }

    @Test
    func `a stylesheet takes the rules of a loop in turn`() {
        let sheet = W3C.CSS.Stylesheet {
            for opacity in ["0", "1"] {
                Self.rule(.class(Name.row), "opacity", opacity)
            }
        }
        #expect(write(sheet) == ".row{opacity:0}.row{opacity:1}")
    }

    @Test
    func `a minified rule keeps a combinator and the rules nested in it`() {
        let rule = W3C.CSS.Rule.style(
            .class(Name.row).child(.class(Name.label)),
            [W3C.CSS.Declaration(name: "opacity", value: "1")],
            rules: [Self.rule(.class(Name.label), "opacity", "0")]
        )
        #expect(write(rule) == ".row>.label{opacity:1;.label{opacity:0}}")
    }
}
