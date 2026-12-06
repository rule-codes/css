public import W3C_CSS
public import W3C_CSS_Color
public import W3C_CSS_Values

extension W3C.CSS.Color.Property {

    public func opacity(_ alpha: Double) -> W3C.CSS.Color.Property {
        switch self {
        case .color(let color):
            return .color(color.opacity(alpha))

        case .global:
            return self
        }
    }

    public func darker(by percent: Double = 0.2) -> W3C.CSS.Color.Property {
        switch self {
        case .color(let color):
            return .color(color.darker(by: percent))

        case .global:
            return self
        }
    }

    public func lighter(by percent: Double = 0.2) -> W3C.CSS.Color.Property {
        switch self {
        case .color(let color):
            return .color(color.lighter(by: percent))

        case .global:
            return self
        }
    }

    public func adjustBrightness(by percent: Double) -> W3C.CSS.Color.Property {
        switch self {
        case .color(let color):
            return .color(color.adjustBrightness(by: percent))

        case .global:
            return self
        }
    }
}
