public import CSS

extension CSS {
    public struct Theming: Sendable {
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
    /// Sets the theme every task reads where no `with(_:operation:)` scope sets one.
    public static func prepare(_ modify: (inout CSS.Theming) -> Void) {
        var values = CSS.Theming()
        modify(&values)
        CSS.Theme._prepare(values.theme)
        CSS.Font.Defaults._prepare(values.font)
    }

    /// Runs `operation` with the theme changed by `modify`, for the current task and its child tasks.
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
