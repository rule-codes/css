import CSS
import CSS_Theming
import CSS_Theming_Foundation_Integration
import Foundation
import Testing
import W3C_CSS_Syntax
import W3C_CSS_Values

enum `DarkModeColor.Theme.Stylesheet Tests` {}

extension `DarkModeColor.Theme.Stylesheet Tests` {
    @Suite
    struct `Translucent Variables Stay Valid CSS` {

        @Test
        func `the default theme's 3-digit hex shorthand white`() {
            let theme = DarkModeColor.Theme.default
            let css = theme.stylesheet.description

            #expect(!css.contains("#fff33"))

            let expected = theme.white.opacity(0.2).description
            #expect(css.contains("--color-white-translucent: \(expected);"))
        }

        @Test
        func `rgba base colors`() {
            var theme = DarkModeColor.Theme.default
            theme.gray = DarkModeColor(
                light: .rgba(10, 20, 30, 0.5),
                dark: .rgba(40, 50, 60, 0.5)
            )
            let css = theme.stylesheet.description
            #expect(
                css.contains("--color-gray-translucent: light-dark(rgba(10, 20, 30, 0.2), rgba(40, 50, 60, 0.2));")
            )
        }

        @Test
        func `named base colors`() {
            var theme = DarkModeColor.Theme.default
            theme.blue = DarkModeColor(light: .named(.blue), dark: .named(.navy))
            let css = theme.stylesheet.description

            let expectedLight = theme.blue.light.opacity(0.2).description
            let expectedDark = theme.blue.dark.opacity(0.2).description
            #expect(css.contains("--color-blue-translucent: light-dark(\(expectedLight), \(expectedDark));"))
        }
    }
}

extension `DarkModeColor.Theme.Stylesheet Tests` {
    @Suite
    struct `Writing To A Directory` {

        @Test
        func `a directory without a trailing slash gets the file inside it`() throws {
            let directory = FileManager.default.temporaryDirectory
                .appendingPathComponent("swift-css-\(UUID().uuidString)")
                .path
            defer { try? FileManager.default.removeItem(atPath: directory) }

            try DarkModeColor.Theme.default.stylesheet.write(to: directory, name: "theme")

            #expect(FileManager.default.fileExists(atPath: directory + "/theme.css"))
            #expect(!FileManager.default.fileExists(atPath: directory + "theme.css"))
        }
    }
}

extension `DarkModeColor.Theme.Stylesheet Tests` {
    @Suite
    struct `Manual Light And Dark Override` {

        @Test
        func `one colour pair is one light-dark value, and data-theme sets the scheme`() {
            let override = DarkModeColor.Theme.Stylesheet.override([
                (name: "accent", color: DarkModeColor(light: .named(.white), dark: .named(.black)))
            ])

            #expect(
                W3C.CSS.Stylesheet.Formatter.readable(W3C.CSS.Stylesheet(override)) == """
                    :root { color-scheme: light dark; --accent: light-dark(white, black); }
                    :root[data-theme="light"] { color-scheme: light; }
                    :root[data-theme="dark"] { color-scheme: dark; }
                    """
            )
        }

        @Test
        func `the theme stylesheet declares each colour pair once, before the utility classes`() {
            var theme = DarkModeColor.Theme.default
            theme.text.primary = DarkModeColor(
                light: .rgb(red: 1, green: 2, blue: 3),
                dark: .rgb(red: 4, green: 5, blue: 6)
            )
            let css = theme.stylesheet.description
            let declaration = "--text-primary: light-dark(rgb(1, 2, 3), rgb(4, 5, 6));"

            #expect(css.hasPrefix(":root { color-scheme: light dark;"))
            #expect(css.ranges(of: declaration).count == 1)
            #expect(css.contains(".text-primary { color: var(--text-primary); }"))
            #expect(css.contains(".bg-elevated { background-color: var(--background-elevated); }"))
            #expect(css.contains(".border-error { border-color: var(--border-error); }"))
            #expect(!css.contains("prefers-color-scheme"))
        }

        @Test
        func `the theme stylesheet has a minified form`() {
            let css = W3C.CSS.Stylesheet.Formatter()(DarkModeColor.Theme.default.stylesheet.sheet)
            #expect(css.contains(":root[data-theme=\"dark\"]{color-scheme:dark}.text-primary{color:var(--text-primary)}"))
        }
    }
}
