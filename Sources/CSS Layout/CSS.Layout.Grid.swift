#if Layout
    public import CSS
    public import CSS_HTML_Render
    import Geometry
    import WHATWG_HTML_Render
    public import Layout
    import W3C_CSS
    import W3C_CSS_Display
    public import W3C_CSS_Values
    import WHATWG_HTML

    extension CSS.Layout {

        public struct Grid<Content: WHATWG.HTML.View> {

            public var layout: Layout::Layout<W3C.CSS.Length, CSS.Layout>.Grid<Content>.Lazy

            public init(_ layout: Layout::Layout<W3C.CSS.Length, CSS.Layout>.Grid<Content>.Lazy) {
                self.layout = layout
            }
        }
    }

    extension CSS.Layout.Grid: WHATWG.HTML.View {

        public var body: some WHATWG.HTML.View {
            var template = ""
            Self.template(layout.columns, into: &template)
            return WHATWG.HTML.ContentDivision.Element { layout.content }
                .css
                .width(.percent(100))
                .display(.grid)
                .columnGap(W3C.CSS.ColumnGap.length(layout.spacing.column.underlying))
                .rowGap(W3C.CSS.RowGap.length(layout.spacing.row.underlying))
                .inlineStyle("grid-template-columns", template as Swift.String?)
        }
    }

    extension CSS.Layout.Grid {

        static func template(
            _ columns: Layout::Layout<W3C.CSS.Length, CSS.Layout>.Grid<Content>.Lazy.Columns,
            into output: inout Swift.String
        ) {
            switch columns {
            case .count(let n):
                output += "repeat(\(n), minmax(0, 1fr))"

            case .fractions(let values):
                for (index, value) in values.enumerated() {
                    if index > 0 { output += " " }
                    output += "minmax(0, \(value))"
                }

            case .autoFill(let width):
                output += "repeat(auto-fill, minmax(\(width), 1fr))"

            case .autoFit(let width):
                output += "repeat(auto-fit, minmax(\(width), 1fr))"
            }
        }
    }
#endif
