public import HTML_Render

@inlinable
public func cssBuilder<Content: WHATWG.HTML.View>(
    @WHATWG.HTML.Builder _ content: () -> Content
) -> WHATWG.HTML.CSS<Content> {
    WHATWG.HTML.CSS<Content>(base: content())
}
