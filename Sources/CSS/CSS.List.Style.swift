import W3C_CSS
import W3C_CSS_Box_Model
public import W3C_CSS_Lists
import W3C_CSS_Values

extension CSS.List {
    @frozen public enum Style {
        case reset
        case style(W3C.CSS.ListStyle)
    }
}

extension CSS.List.Style: Swift.Equatable {}
extension CSS.List.Style: Swift.Hashable {}
