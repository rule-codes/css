public import CSS_Theming

extension CSS.Theme.Stylesheet.Foundation {

    @frozen public enum Error: Swift.Error, Sendable {

        case directoryCreationFailed(path: String, reason: String)

        case fileWriteFailed(path: String, reason: String)
    }
}
