import CSS
import CSS_Theming
import CSS_Theming_Foundation_Integration
import Foundation
import Testing

enum `DarkModeColor.Theme.StyleSheet Tests` {}

extension `DarkModeColor.Theme.StyleSheet Tests` {
    @Suite
    struct `Translucent Variables Stay Valid CSS` {

        @Test
        func `the default theme's 3-digit hex shorthand white`() {
            let theme = DarkModeColor.Theme.default
            let css = theme.stylesheet.description

            #expect(!css.contains("#fff33"))

            let expected = theme.white.light.opacity(0.2).description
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

            let expectedLight = theme.gray.light.opacity(0.2).description
            let expectedDark = theme.gray.dark.opacity(0.2).description
            #expect(css.contains("--color-gray-translucent: \(expectedLight);"))
            #expect(css.contains("--color-gray-translucent: \(expectedDark);"))
        }

        @Test
        func `named base colors`() {
            var theme = DarkModeColor.Theme.default
            theme.blue = DarkModeColor(light: .named(.blue), dark: .named(.navy))
            let css = theme.stylesheet.description

            let expectedLight = theme.blue.light.opacity(0.2).description
            let expectedDark = theme.blue.dark.opacity(0.2).description
            #expect(css.contains("--color-blue-translucent: \(expectedLight);"))
            #expect(css.contains("--color-blue-translucent: \(expectedDark);"))
        }
    }
}

extension `DarkModeColor.Theme.StyleSheet Tests` {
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

extension `DarkModeColor.Theme.StyleSheet Tests` {
    @Suite
    struct `Manual Light And Dark Override` {

        @Test
        func `one colour pair is written in all three places, each with its color scheme`() {
            let override = DarkModeColor.Theme.StyleSheet.override([
                (name: "accent", color: DarkModeColor(light: .named(.white), dark: .named(.black)))
            ])

            #expect(
                override == """
                    :root {
                        color-scheme: light dark;
                        --accent: white;
                    }

                    @media (prefers-color-scheme: dark) {
                        :root:not([data-theme="light"]) {
                            --accent: black;
                        }
                    }

                    :root[data-theme="light"] {
                        color-scheme: light;
                    }

                    :root[data-theme="dark"] {
                        color-scheme: dark;
                        --accent: black;
                    }
                    """
            )
        }

        @Test
        func `the theme stylesheet writes the override for its colour pairs`() {
            var theme = DarkModeColor.Theme.default
            theme.text.primary = DarkModeColor(
                light: .rgb(red: 1, green: 2, blue: 3),
                dark: .rgb(red: 4, green: 5, blue: 6)
            )
            let css = theme.stylesheet.description
            let light = "--text-primary: \(theme.text.primary.light.description);"
            let dark = "--text-primary: \(theme.text.primary.dark.description);"

            let root = css.range(of: ":root {")!
            let media = css.range(of: "@media (prefers-color-scheme: dark) {")!
            let notLight = css.range(of: ":root:not([data-theme=\"light\"]) {")!
            let forcedDark = css.range(of: ":root[data-theme=\"dark\"] {")!
            let lightDeclaration = css.range(of: light)!

            #expect(root.upperBound < lightDeclaration.lowerBound)
            #expect(lightDeclaration.upperBound < media.lowerBound)
            #expect(media.upperBound < notLight.lowerBound)
            #expect(notLight.upperBound < forcedDark.lowerBound)
            #expect(css.ranges(of: light).count == 1)
            #expect(css.ranges(of: dark).count == 2)
            #expect(css.range(of: dark, range: notLight.upperBound..<forcedDark.lowerBound) != nil)
            #expect(css.range(of: dark, range: forcedDark.upperBound..<css.endIndex) != nil)
        }
    }
}
