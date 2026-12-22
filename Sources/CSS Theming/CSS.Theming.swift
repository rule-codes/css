public import CSS

extension CSS {
    @frozen public struct Theming {
        public var theme: CSS.Theme
        public var font: CSS.Font.Defaults

        public init(
            theme: CSS.Theme = .current,
            font: CSS.Font.Defaults = .current
        ) {
            self.theme = theme
            self.font = font
        }
    }
}

extension CSS.Theming {
    public static func prepare(_ modify: (inout CSS.Theming) -> Void) {
        var values = CSS.Theming()
        modify(&values)
        CSS.Theme._prepare(values.theme)
        CSS.Font.Defaults._prepare(values.font)
    }

    public static func with<R, Failure: Swift.Error>(
        _ modify: (inout CSS.Theming) -> Void,
        operation: () throws(Failure) -> R
    ) throws(Failure) -> R {
        var values = CSS.Theming()
        modify(&values)
        return try CSS.Theme.with(values.theme) { () throws(Failure) -> R in
            try CSS.Font.Defaults.with(values.font, operation: operation)
        }
    }

    nonisolated(nonsending)
        public static func with<R, Failure: Swift.Error>(
            _ modify: (inout CSS.Theming) -> Void,
            operation: nonisolated(nonsending) () async throws(Failure) -> R
        ) async throws(Failure) -> R
    {
        var values = CSS.Theming()
        modify(&values)
        return try await CSS.Theme.with(values.theme) {
            () async throws(Failure) -> R in
            try await CSS.Font.Defaults.with(values.font, operation: operation)
        }
    }
}

extension CSS.Theming: Swift.Equatable {}
extension CSS.Theming: Swift.Hashable {}
