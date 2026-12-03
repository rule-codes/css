public import W3C_CSS

public enum Side: Sendable, Hashable {
    case top(LengthPercentage)
    case bottom(LengthPercentage)
    case left(LengthPercentage)
    case right(LengthPercentage)
}
