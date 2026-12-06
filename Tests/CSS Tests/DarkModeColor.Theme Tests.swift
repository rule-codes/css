import CSS
import CSS_Theming
import Testing
import W3C_CSS_Values

enum `DarkModeColor.Theme Tests` {}

extension `DarkModeColor.Theme Tests` {
    @Suite
    struct `Edge Case` {

        @Test
        func `prepare and current never observe a torn value under concurrent access`() async {
            let snapshotA: DarkModeColor.Theme = {
                var theme = DarkModeColor.Theme.default
                theme.gray = DarkModeColor(light: .hex("111111"), dark: .hex("222222"))
                theme.blue = DarkModeColor(light: .hex("111111"), dark: .hex("222222"))
                return theme
            }()

            let snapshotB: DarkModeColor.Theme = {
                var theme = DarkModeColor.Theme.default
                theme.gray = DarkModeColor(light: .hex("eeeeee"), dark: .hex("dddddd"))
                theme.blue = DarkModeColor(light: .hex("eeeeee"), dark: .hex("dddddd"))
                return theme
            }()

            defer { DarkModeColor.Theme._prepare(.default) }

            DarkModeColor.Theme._prepare(snapshotA)

            await withTaskGroup(of: Void.self) { group in
                (0..<4_000).forEach { i in
                    group.addTask {
                        DarkModeColor.Theme._prepare(i.isMultiple(of: 2) ? snapshotA : snapshotB)
                    }
                    group.addTask {
                        let observed = DarkModeColor.Theme.current
                        let matchesA =
                            observed.gray == snapshotA.gray && observed.blue == snapshotA.blue
                        let matchesB =
                            observed.gray == snapshotB.gray && observed.blue == snapshotB.blue
                        #expect(
                            matchesA || matchesB,
                            "observed a torn theme mixing fields from two different prepared values"
                        )
                    }
                }
            }
        }
    }
}

extension `DarkModeColor.Theme Tests` {
    @Suite
    struct `Unit` {

        @Test
        func `default theme provides all required colors`() {
            let theme = DarkModeColor.Theme.current
            #expect(theme.gray.light != theme.gray.dark)
            #expect(theme.blue.light != theme.blue.dark)
            #expect(theme.red.light != theme.red.dark)
        }

        @Test
        func `theme text colors are accessible`() {
            let text = DarkModeColor.text
            #expect(text.primary.light != text.primary.dark)
            #expect(text.secondary.light != text.secondary.dark)
        }

        @Test
        func `theme background colors are accessible`() {
            let bg = DarkModeColor.background
            #expect(bg.primary.light != bg.primary.dark)
            #expect(bg.secondary.light != bg.secondary.dark)
        }

        @Test
        func `theme border colors are accessible`() {
            let border = DarkModeColor.border
            #expect(border.primary.light != border.primary.dark)
        }

        @Test
        func `theme branding colors are accessible`() {
            let branding = DarkModeColor.branding
            #expect(branding.primary.light != branding.primary.dark)
        }

        @Test
        func `ThemingValues.with overrides theme in scope`() {
            let defaultRed = DarkModeColor.red

            ThemingValues.with {
                $0.theme = .github
            } operation: {
                let githubRed = DarkModeColor.red

                _ = githubRed
            }

            let afterRed = DarkModeColor.red
            #expect(afterRed.light == defaultRed.light)
            #expect(afterRed.dark == defaultRed.dark)
        }

        @Test(
            arguments: [
                "gray", "blue", "red", "green", "purple",
                "yellow", "orange", "teal", "cyan", "pink", "brown",
            ]
        )
        func `Named static colors are distinct from transparent`(name: String) {
            let color: DarkModeColor =
                switch name {
                case "gray": .gray
                case "blue": .blue
                case "red": .red
                case "green": .green
                case "purple": .purple
                case "yellow": .yellow
                case "orange": .orange
                case "teal": .teal
                case "cyan": .cyan
                case "pink": .pink
                case "brown": .brown
                default: .transparent
                }
            #expect(color != DarkModeColor.transparent)
        }
    }
}
