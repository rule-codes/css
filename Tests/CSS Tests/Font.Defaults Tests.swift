import CSS
import CSS_Theming
import Testing
import W3C_CSS_Fonts
import W3C_CSS_Text
import W3C_CSS_Values

enum `Font.Defaults Tests` {}

extension `Font.Defaults Tests` {
    @Suite
    struct `Edge Case` {

        @Test
        func `prepare and current never observe a torn value under concurrent access`() async {
            let snapshotA: Font.Defaults = {
                var defaults = Font.Defaults.default
                let marker = Font(
                    family: .systemUi,
                    size: .rem(1),
                    stretch: .normal,
                    style: .normal,
                    variant: .normal,
                    weight: .bold,
                    lineHeight: 1
                )
                defaults.title = marker
                defaults.body = marker
                return defaults
            }()

            let snapshotB: Font.Defaults = {
                var defaults = Font.Defaults.default
                let marker = Font(
                    family: .systemUi,
                    size: .rem(2),
                    stretch: .normal,
                    style: .normal,
                    variant: .normal,
                    weight: .light,
                    lineHeight: 2
                )
                defaults.title = marker
                defaults.body = marker
                return defaults
            }()

            defer { Font.Defaults._prepare(.default) }

            Font.Defaults._prepare(snapshotA)

            await withTaskGroup(of: Void.self) { group in
                (0..<4_000).forEach { i in
                    group.addTask {
                        Font.Defaults._prepare(
                            i.isMultiple(of: 2) ? snapshotA : snapshotB
                        )
                    }
                    group.addTask {
                        let observed = Font.Defaults.current
                        let matchesA =
                            observed.title == snapshotA.title && observed.body == snapshotA.body
                        let matchesB =
                            observed.title == snapshotB.title && observed.body == snapshotB.body
                        #expect(
                            matchesA || matchesB,
                            "observed a torn Font.Defaults mixing fields from two different prepared values"
                        )
                    }
                }
            }
        }
    }
}
