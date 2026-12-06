public import CSS
import W3C_CSS

extension CSS.Theme.Background {
    /// The muted backgrounds of the status roles: `muted.error`, `muted.success` and so on.
    public struct Muted: Sendable {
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
