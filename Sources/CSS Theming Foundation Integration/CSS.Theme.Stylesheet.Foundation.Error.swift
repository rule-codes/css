public import CSS_Theming

extension CSS.Theme.Stylesheet.Foundation {

    @frozen public enum Error: Swift.Error {

        case directoryCreationFailed(path: String, reason: String)

        case fileWriteFailed(path: String, reason: String)
    }
}

extension CSS.Theme.Stylesheet.Foundation.Error: Swift.Equatable {}
extension CSS.Theme.Stylesheet.Foundation.Error: Swift.Hashable {}
