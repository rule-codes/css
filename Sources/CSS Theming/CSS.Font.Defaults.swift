import Synchronization
import W3C_CSS
import W3C_CSS_Fonts
import W3C_CSS_Text
import W3C_CSS_Values

extension CSS.Font {
    @frozen public struct Defaults: Sendable {
        // swift-linter:disable:next compound identifier
        // REASON: the name of Apple's text style (SwiftUI Font.TextStyle), which this family follows.
        public var extraLargeTitle2: CSS.Font
        // swift-linter:disable:next compound identifier
        // REASON: the name of Apple's text style (SwiftUI Font.TextStyle), which this family follows.
        public var extraLargeTitle: CSS.Font
        // swift-linter:disable:next compound identifier
        // REASON: the name of Apple's text style (SwiftUI Font.TextStyle), which this family follows.
        public var largeTitle: CSS.Font
        public var title: CSS.Font
        public var title2: CSS.Font
        public var title3: CSS.Font
        public var headline: CSS.Font
        public var subheadline: CSS.Font
        public var body: CSS.Font
        public var callout: CSS.Font
        public var caption: CSS.Font
        public var caption2: CSS.Font
        public var footnote: CSS.Font

        public init(
            extraLargeTitle2: CSS.Font,
            extraLargeTitle: CSS.Font,
            largeTitle: CSS.Font,
            title: CSS.Font,
            title2: CSS.Font,
            title3: CSS.Font,
            headline: CSS.Font,
            subheadline: CSS.Font,
            body: CSS.Font,
            callout: CSS.Font,
            caption: CSS.Font,
            caption2: CSS.Font,
            footnote: CSS.Font
        ) {
            self.extraLargeTitle2 = extraLargeTitle2
            self.extraLargeTitle = extraLargeTitle
            self.largeTitle = largeTitle
            self.title = title
            self.title2 = title2
            self.title3 = title3
            self.headline = headline
            self.subheadline = subheadline
            self.body = body
            self.callout = callout
            self.caption = caption
            self.caption2 = caption2
            self.footnote = footnote
        }
    }
}

extension CSS.Font.Defaults {
    // swift-linter:disable:next lock without reason
    // REASON: rendering reads the prepared fonts through the synchronous static `current`, so an actor cannot hold them; a Mutex owns the value.
    private static let _preparedStorage: Mutex<CSS.Font.Defaults> = Mutex(.default)

    @TaskLocal private static var _scoped: CSS.Font.Defaults? = nil

    public static var current: CSS.Font.Defaults {
        _scoped ?? _preparedStorage.withLock { $0 }
    }

    public static func _prepare(_ value: CSS.Font.Defaults) {
        _preparedStorage.withLock { $0 = value }
    }
}

extension CSS.Font {
    // swift-linter:disable:next compound identifier
    // REASON: the name of Apple's text style (SwiftUI Font.TextStyle), which this family follows.
    public static var extraLargeTitle2: CSS.Font { .font.extraLargeTitle2 }
    // swift-linter:disable:next compound identifier
    // REASON: the name of Apple's text style (SwiftUI Font.TextStyle), which this family follows.
    public static var extraLargeTitle: CSS.Font { .font.extraLargeTitle }
    // swift-linter:disable:next compound identifier
    // REASON: the name of Apple's text style (SwiftUI Font.TextStyle), which this family follows.
    public static var largeTitle: CSS.Font { .font.largeTitle }
    public static var title: CSS.Font { .font.title }
    public static var title2: CSS.Font { .font.title2 }
    public static var title3: CSS.Font { .font.title3 }
    public static var headline: CSS.Font { .font.headline }
    public static var subheadline: CSS.Font { .font.subheadline }
    public static var body: CSS.Font { .font.body }
    public static var callout: CSS.Font { .font.callout }
    public static var caption: CSS.Font { .font.caption }
    public static var caption2: CSS.Font { .font.caption2 }
    public static var footnote: CSS.Font { .font.footnote }
}

extension CSS.Font {
    public static func body(_ size: Size) -> CSS.Font {
        switch size {
        case .small: .caption
        case .regular: .body
        }
    }
}

extension CSS.Font {
    public static var font: CSS.Font.Defaults {
        CSS.Font.Defaults.current
    }
}

extension CSS.Font.Defaults {
    public static var `default`: Self {
        .init(
            extraLargeTitle2: .init(
                family: .systemUi,
                size: .rem(2.75),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .light,
                lineHeight: 1.1
            ),
            extraLargeTitle: .init(
                family: .systemUi,
                size: .rem(2.25),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .light,
                lineHeight: 1.1
            ),
            largeTitle: .init(
                family: .systemUi,
                size: .rem(2),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.15
            ),
            title: .init(
                family: .systemUi,
                size: .rem(1.75),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.2
            ),
            title2: .init(
                family: .systemUi,
                size: .rem(1.375),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.25
            ),
            title3: .init(
                family: .systemUi,
                size: .rem(1.25),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.3
            ),
            headline: .init(
                family: .systemUi,
                size: .rem(1.0625),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .semiBold,
                lineHeight: 1.35
            ),
            subheadline: .init(
                family: .systemUi,
                size: .rem(0.9375),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.4
            ),
            body: .init(
                family: .systemUi,
                size: .rem(1),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.5
            ),
            callout: .init(
                family: .systemUi,
                size: .rem(1),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.4
            ),
            caption: .init(
                family: .systemUi,
                size: .rem(0.75),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.35
            ),
            caption2: .init(
                family: .systemUi,
                size: .rem(0.6875),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.3
            ),
            footnote: .init(
                family: .systemUi,
                size: .rem(0.8125),
                stretch: .normal,
                style: .normal,
                variant: .normal,
                weight: .normal,
                lineHeight: 1.35
            )
        )
    }
}

extension CSS.Font.Defaults {
    public static func with<R, Failure: Swift.Error>(
        _ font: CSS.Font.Defaults,
        operation: () throws(Failure) -> R
    ) throws(Failure) -> R {
        try $_scoped.withValue(font) { Result { () throws(Failure) -> R in try operation() } }.get()
    }

    nonisolated(nonsending)
        public static func with<R, Failure: Swift.Error>(
            _ font: CSS.Font.Defaults,
            operation: nonisolated(nonsending) () async throws(Failure) -> R
        ) async throws(Failure) -> R
    {
        try await $_scoped.withValue(font) { () async -> Result<R, Failure> in
            do throws(Failure) {
                return .success(try await operation())
            } catch {
                return .failure(error)
            }
        }
        .get()
    }
}
