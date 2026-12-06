public import CSS
import W3C_CSS

extension CSS.Theme.Branding {
    /// The subtle forms of the brand colours: `subtle.primary` and `subtle.secondary`.
    public struct Subtle: Sendable {
        public var primary: CSS.Color
        public var secondary: CSS.Color

        public init(primary: CSS.Color, secondary: CSS.Color) {
            self.primary = primary
            self.secondary = secondary
        }
    }
}
