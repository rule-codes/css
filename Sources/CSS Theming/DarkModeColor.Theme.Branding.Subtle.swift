public import CSS
import W3C_CSS

extension DarkModeColor.Theme.Branding {
    /// The subtle forms of the brand colours: `subtle.primary` and `subtle.secondary`.
    public struct Subtle: Sendable {
        public var primary: DarkModeColor
        public var secondary: DarkModeColor

        public init(primary: DarkModeColor, secondary: DarkModeColor) {
            self.primary = primary
            self.secondary = secondary
        }
    }
}
