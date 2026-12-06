import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS.ColorConvertible {

    public static func hex(_ hexColor: W3C.CSS.HexColor) -> Self {
        return .color(.hex(hexColor))
    }
}
