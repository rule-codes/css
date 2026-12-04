public import CSS
import W3C_CSS

extension DarkModeColor.Theme.Border {
    /// The muted borders of the status roles: `muted.info`.
    public struct Muted: Sendable {
        public var info: DarkModeColor

        public init(info: DarkModeColor) {
            self.info = info
        }
    }
}
