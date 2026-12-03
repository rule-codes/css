public import CSS_HTML_Rendering
public import CSS_Standard
public import HTML_Rendering

extension HTML.AtRule.Media {

    public static let dark = Self(W3C_CSS_MediaQueries.Media.dark)

    public static let print = Self(W3C_CSS_MediaQueries.Media.print)
    public static let desktop = Self(W3C_CSS_MediaQueries.Media.desktop)
    public static let mobile = Self(W3C_CSS_MediaQueries.Media.mobile)
    public static let tablet = Self(W3C_CSS_MediaQueries.Media.tablet)
    public static let landscape = Self(W3C_CSS_MediaQueries.Media.landscape)
    public static let portrait = Self(W3C_CSS_MediaQueries.Media.portrait)

    /// Two or more device pixels to a CSS pixel (Media Queries Level 4, section 5.3).
    public static let retina = Self(W3C_CSS_MediaQueries.Media.minResolution(.dppx(2)))

    public static let smallMobile = Self(W3C_CSS_MediaQueries.Media.smallMobile)
    public static let largeMobile = Self(W3C_CSS_MediaQueries.Media.largeMobile)
    public static let largeDesktop = Self(W3C_CSS_MediaQueries.Media.largeDesktop)
    public static let hover = Self(W3C_CSS_MediaQueries.Media.hover)
    public static let reducedMotion = Self(W3C_CSS_MediaQueries.Media.reducedMotion)
}
