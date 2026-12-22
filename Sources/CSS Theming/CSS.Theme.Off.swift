public import CSS
import W3C_CSS

extension CSS.Theme {
    @frozen public struct Off {
        public var black: CSS.Color
        public var white: CSS.Color

        public init(black: CSS.Color, white: CSS.Color) {
            self.black = black
            self.white = white
        }
    }
}

extension CSS.Theme.Off: Swift.Equatable {}
extension CSS.Theme.Off: Swift.Hashable {}
