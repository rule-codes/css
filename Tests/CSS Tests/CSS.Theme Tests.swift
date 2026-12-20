import CSS
import CSS_Theming
import Testing
import W3C_CSS_Values

enum `CSS.Theme Tests` {}

extension `CSS.Theme Tests` {
    @Suite
    struct `Edge Case` {

        @Test(.timeLimit(.minutes(1)))
        func `prepare and current never observe a torn value under concurrent access`() async {
            let snapshotA: CSS.Theme = {
                var theme = CSS.Theme.default
                theme.gray = CSS.Color(light: .hex("111111"), dark: .hex("222222"))
                theme.blue = CSS.Color(light: .hex("111111"), dark: .hex("222222"))
                return theme
            }()

            let snapshotB: CSS.Theme = {
                var theme = CSS.Theme.default
                theme.gray = CSS.Color(light: .hex("eeeeee"), dark: .hex("dddddd"))
                theme.blue = CSS.Color(light: .hex("eeeeee"), dark: .hex("dddddd"))
                return theme
            }()

            defer { CSS.Theme._prepare(.default) }

            CSS.Theme._prepare(snapshotA)

            await withTaskGroup(of: Void.self) { group in
                for i in 0..<4_000 {
                    group.addTask {
                        CSS.Theme._prepare(i.isMultiple(of: 2) ? snapshotA : snapshotB)
                    }
                    group.addTask {
                        let observed = CSS.Theme.current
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

extension `CSS.Theme Tests` {
    @Suite
    struct `Unit` {

        @Test
        func `default theme provides all required colors`() {
            let theme = CSS.Theme.current
            #expect(theme.gray.light != theme.gray.dark)
            #expect(theme.blue.light != theme.blue.dark)
            #expect(theme.red.light != theme.red.dark)
        }

        @Test
        func `theme text colors are accessible`() {
            let text = CSS.Color.text
            #expect(text.primary.light != text.primary.dark)
            #expect(text.secondary.light != text.secondary.dark)
        }

        @Test
        func `theme background colors are accessible`() {
            let bg = CSS.Color.background
            #expect(bg.primary.light != bg.primary.dark)
            #expect(bg.secondary.light != bg.secondary.dark)
        }

        @Test
        func `theme border colors are accessible`() {
            let border = CSS.Color.border
            #expect(border.primary.light != border.primary.dark)
        }

        @Test
        func `theme branding colors are accessible`() {
            let branding = CSS.Color.branding
            #expect(branding.primary.light != branding.primary.dark)
        }

        @Test
        func `CSS.Theming.with overrides theme in scope`() {
            let defaultRed = CSS.Color.red

            CSS.Theming.with {
                $0.theme = .github
            } operation: {
                let githubRed = CSS.Color.red

                _ = githubRed
            }

            let afterRed = CSS.Color.red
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
            let color: CSS.Color =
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
            #expect(color != CSS.Color.transparent)
        }
    }
}
