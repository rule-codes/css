import W3C_CSS

extension W3C.CSS.ColorConvertible {

    public static func hex(_ hexColor: W3C.CSS.HexColor) -> Self {
        return .color(.hex(hexColor))
    }
}
