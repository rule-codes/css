import CSS
import CSS_Test_Support
import Testing

enum Name: String {
    case row
    case label
}

@Suite
struct `Stylesheet Tests` {

    @Test
    func `a rule takes its declarations from the css chain, in the order written`() {
        let rule = W3C.CSS.Rule(.class(Name.row)) { $0.display(.flex).opacity(0).display(.none) }
        #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{display:flex;opacity:0;display:none}")
    }

    @Test
    func `the minified form keeps a descendant's space and drops the rest`() {
        let write = W3C.CSS.Stylesheet.Formatter()
        let rule = W3C.CSS.Rule(.type("ul").child(.type("li")).subsequent(.type("li")).descendant(.type("a"))) { $0.opacity(1) }
        #expect(write(rule) == "ul>li~li a{opacity:1}")
        #expect(W3C.CSS.Stylesheet.Formatter.readable(rule) == rule.description)
    }

    @Test
    func `a rule can name several selectors`() {
        let rule = W3C.CSS.Rule(.class(Name.row).hover, .class(Name.row).child(.class(Name.label))) { $0.opacity(1) }
        #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row:hover,.row>.label{opacity:1}")
    }

    @Test
    func `a stylesheet keeps its rules in source order, media rules among them`() {
        let sheet = W3C.CSS.Stylesheet {
            W3C.CSS.Rule(.class(Name.row)) { $0.display(.flex) }
            W3C.CSS.Rule.media(.minWidth(.px(761))) {
                W3C.CSS.Rule(.class(Name.row)) { $0.display(.none) }
            }
            W3C.CSS.Rule(.class(Name.label)) { $0.opacity(0) }
        }
        #expect(W3C.CSS.Stylesheet.Formatter()(sheet) == ".row{display:flex}@media (min-width: 761px){.row{display:none}}.label{opacity:0}")
    }

    @Test
    func `a stylesheet takes rules chosen at run time`() {
        let wide = true
        let sheet = W3C.CSS.Stylesheet {
            if wide {
                W3C.CSS.Rule(.class(Name.row)) { $0.display(.flex) }
            }
            for name in [Name.row, .label] {
                W3C.CSS.Rule(.class(name)) { $0.opacity(1) }
            }
        }
        #expect(sheet.rules.count == 3)
    }
}

@Suite
struct `Overload Tests` {

    @Test
    func `a colour by name takes the form that follows dark mode`() throws {
        let html = try String(HTML.Document { tag("p").css.color(.red) })
        #expect(html.contains("prefers-color-scheme: dark"))
    }

    @Test
    func `none stays the property's own none beside the sugar overloads`() {
        let rule = W3C.CSS.Rule(.class(Name.row)) { $0.display(.none).transition(.none) }
        #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{display:none;transition:none 0s ease}")
    }

    @Test
    func `position alone is one step, and its sugar still sets the sides`() {
        let alone = W3C.CSS.Rule(.class(Name.row)) { $0.position(.absolute).opacity(0) }
        #expect(W3C.CSS.Stylesheet.Formatter()(alone) == ".row{position:absolute;opacity:0}")
        let sided = W3C.CSS.Rule(.class(Name.row)) { $0.position(.absolute, top: .px(4), right: .px(4), bottom: .px(4), left: .px(4)) }
        #expect(W3C.CSS.Stylesheet.Formatter()(sided) == ".row{position:absolute;top:4px;left:4px;right:4px;bottom:4px}")
    }

    @Test
    func `keyframes are declared with the chain`() {
        let rule = W3C.CSS.Rule.keyframes("fade") {
            W3C.CSS.Rule.keyframe(.from) { $0.opacity(0).transform(.translateY(.px(8))) }
            W3C.CSS.Rule.keyframe(.to) { $0.opacity(1) }
        }
        #expect(W3C.CSS.Stylesheet.Formatter()(rule) == "@keyframes fade{from{opacity:0;transform:translateY(8px)}to{opacity:1}}")
    }
}

@Suite
struct `Colour Tests` {
    @Test
    func `a colour shortcut is the CSS colour, with the dark-mode forms beside it`() throws {
        let rule = W3C.CSS.Rule(.class(Name.row)) { $0.color(.hex("333333")).backgroundColor(.named(.white)) }
        #expect(W3C.CSS.Stylesheet.Formatter()(rule) == ".row{color:#333333;background-color:white}")
    }
}
