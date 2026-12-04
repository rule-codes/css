public import CSS
import W3C_CSS

extension DarkModeColor.Theme {
    /// Black and white softened for large areas: `off.black` and `off.white`.
    public struct Off: Sendable {
        public var black: DarkModeColor
        public var white: DarkModeColor

        public init(black: DarkModeColor, white: DarkModeColor) {
            self.black = black
            self.white = white
        }
    }
}
