public import CSS

public struct ThemingValues: Sendable {
    public var theme: DarkModeColor.Theme
    public var font: Font.Defaults

    public init(
        theme: DarkModeColor.Theme = .current,
        font: Font.Defaults = .current
    ) {
        self.theme = theme
        self.font = font
    }
}

extension ThemingValues {
    /// Sets the theme every task reads where no `with(_:operation:)` scope sets one.
    public static func prepare(_ modify: (inout ThemingValues) -> Void) {
        var values = ThemingValues()
        modify(&values)
        DarkModeColor.Theme._prepare(values.theme)
        Font.Defaults._prepare(values.font)
    }

    /// Runs `operation` with the theme changed by `modify`, for the current task and its child tasks.
    public static func with<R, Failure: Swift.Error>(
        _ modify: (inout ThemingValues) -> Void,
        operation: () throws(Failure) -> R
    ) throws(Failure) -> R {
        var values = ThemingValues()
        modify(&values)
        return try DarkModeColor.Theme.with(values.theme) { () throws(Failure) -> R in
            try Font.Defaults.with(values.font, operation: operation)
        }
    }

    nonisolated(nonsending)
        public static func with<R, Failure: Swift.Error>(
            _ modify: (inout ThemingValues) -> Void,
            operation: nonisolated(nonsending) () async throws(Failure) -> R
        ) async throws(Failure) -> R
    {
        var values = ThemingValues()
        modify(&values)
        return try await DarkModeColor.Theme.with(values.theme) {
            () async throws(Failure) -> R in
            try await Font.Defaults.with(values.font, operation: operation)
        }
    }
}

@available(*, deprecated, message: "rewrite: ThemingValues.prepare($0)")
public func prepareDependencies(
    _ modify: (inout ThemingValues) -> Void
) {
    ThemingValues.prepare(modify)
}

@available(*, deprecated, message: "rewrite: ThemingValues.with($0, operation: $1)")
public func withDependencies<R, Failure: Swift.Error>(
    _ modify: (inout ThemingValues) -> Void,
    operation: () throws(Failure) -> R
) throws(Failure) -> R {
    try ThemingValues.with(modify, operation: operation)
}

@available(*, deprecated, message: "rewrite: ThemingValues.with($0, operation: $1)")
nonisolated(nonsending)
    public func withDependencies<R, Failure: Swift.Error>(
        _ modify: (inout ThemingValues) -> Void,
        operation: nonisolated(nonsending) () async throws(Failure) -> R
    ) async throws(Failure) -> R
{
    try await ThemingValues.with(modify, operation: operation)
}
