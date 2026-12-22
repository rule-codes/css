public import CSS
import W3C_CSS

extension CSS.Theme.Background {
    @frozen public struct Muted {
        public var error: CSS.Color
        public var success: CSS.Color
        public var warning: CSS.Color
        public var info: CSS.Color

        public init(error: CSS.Color, success: CSS.Color, warning: CSS.Color, info: CSS.Color) {
            self.error = error
            self.success = success
            self.warning = warning
            self.info = info
        }
    }
}

extension CSS.Theme.Background.Muted: Swift.Equatable {}
extension CSS.Theme.Background.Muted: Swift.Hashable {}
