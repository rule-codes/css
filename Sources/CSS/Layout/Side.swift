public import W3C_CSS
public import W3C_CSS_Values

public enum Side: Sendable, Hashable {
    case top(W3C.CSS.LengthPercentage)
    case bottom(W3C.CSS.LengthPercentage)
    case left(W3C.CSS.LengthPercentage)
    case right(W3C.CSS.LengthPercentage)
}
