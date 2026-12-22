import CSS_HTML_Render
public import W3C_CSS
public import W3C_CSS_Backgrounds
public import W3C_CSS_Values

extension CSS {
    @frozen public struct Border: Equatable {
        public var sides: Swift.Set<Side>?
        public var width: W3C.CSS.BorderWidth?
        public var style: W3C.CSS.LineStyle?
        public var color: CSS.Color?

        public init(
            sides: Swift.Set<Side>? = nil,
            width: W3C.CSS.BorderWidth? = nil,
            style: W3C.CSS.LineStyle? = .solid,
            color: CSS.Color? = nil
        ) {
            self.width = width
            self.style = style
            self.color = color
            self.sides = sides
        }
    }
}

extension CSS.Border: Swift.Hashable {}
