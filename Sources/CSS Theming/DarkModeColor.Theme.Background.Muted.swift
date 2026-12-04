public import CSS
import W3C_CSS

extension DarkModeColor.Theme.Background {
    /// The muted backgrounds of the status roles: `muted.error`, `muted.success` and so on.
    public struct Muted: Sendable {
        public var error: DarkModeColor
        public var success: DarkModeColor
        public var warning: DarkModeColor
        public var info: DarkModeColor

        public init(error: DarkModeColor, success: DarkModeColor, warning: DarkModeColor, info: DarkModeColor) {
            self.error = error
            self.success = success
            self.warning = warning
            self.info = info
        }
    }
}
