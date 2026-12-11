public import CSS
import W3C_CSS

extension CSS.Theme.Border {
    @frozen public struct Muted: Sendable {
        public var info: CSS.Color

        public init(info: CSS.Color) {
            self.info = info
        }
    }
}
