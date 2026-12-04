extension Font {
    public enum Size {
        case small
        case regular
    }
}

extension Font {
    @available(*, deprecated, renamed: "Size")
    public typealias BodySize = Size
}
