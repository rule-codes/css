public import CSS
import W3C_CSS

extension CSS.Theme.Branding {
    @frozen public struct Subtle {
        public var primary: CSS.Color
        public var secondary: CSS.Color

        public init(primary: CSS.Color, secondary: CSS.Color) {
            self.primary = primary
            self.secondary = secondary
        }
    }
}

extension CSS.Theme.Branding.Subtle: Swift.Equatable {}
extension CSS.Theme.Branding.Subtle: Swift.Hashable {}
