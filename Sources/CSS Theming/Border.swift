import CSS_HTML_Rendering
public import W3C_CSS

public struct Border: Equatable, Sendable {
    public var sides: Swift.Set<Side>?
    public var width: BorderWidth?
    public var style: W3C_CSS::LineStyle?
    public var color: DarkModeColor?

    public init(
        sides: Swift.Set<Side>? = nil,
        width: BorderWidth? = nil,
        style: W3C_CSS::LineStyle? = .solid,
        color: DarkModeColor? = nil
    ) {
        self.width = width
        self.style = style
        self.color = color
        self.sides = sides
    }
}
