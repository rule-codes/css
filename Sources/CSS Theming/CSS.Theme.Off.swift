public import CSS
import W3C_CSS

extension CSS.Theme {
    /// Black and white softened for large areas: `off.black` and `off.white`.
    public struct Off: Sendable {
        public var black: CSS.Color
        public var white: CSS.Color

        public init(black: CSS.Color, white: CSS.Color) {
            self.black = black
            self.white = white
        }
    }
}
