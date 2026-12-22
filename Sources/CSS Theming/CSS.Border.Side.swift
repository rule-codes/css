extension CSS.Border {
    @frozen public enum Side: String, Hashable, CaseIterable {
        case top, left, right, bottom
    }
}

extension CSS.Border.Side {
    public static let all: [Self] = allCases
}
