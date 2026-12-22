public import W3C_CSS
public import WHATWG_HTML_Render

extension W3C.CSS.HTML.Render {

    public protocol Declared {
        var declared: [WHATWG.HTML.Style.Declared] { get }
    }
}

extension WHATWG.HTML.Empty: W3C.CSS.HTML.Render.Declared {
    public var declared: [WHATWG.HTML.Style.Declared] { [] }
}

extension WHATWG.HTML.Styled: W3C.CSS.HTML.Render.Declared where Content: W3C.CSS.HTML.Render.Declared {
    public var declared: [WHATWG.HTML.Style.Declared] {
        content.value.declared
            + (property.map {
                [WHATWG.HTML.Style.Declared($0.declaration, atRule: atRule, selector: selector, pseudo: pseudo)]
            } ?? [])
    }
}

extension WHATWG.HTML.CSS: W3C.CSS.HTML.Render.Declared where Base: W3C.CSS.HTML.Render.Declared {
    public var declared: [WHATWG.HTML.Style.Declared] { base.declared }
}
