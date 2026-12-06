extension CSS.Border {
    public enum Side: String, Hashable, Sendable, CaseIterable {
        case top, left, right, bottom
    }
}

extension CSS.Border.Side {
    public static let all: [Self] = allCases
}
