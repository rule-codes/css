import CSS
import CSS_Theming
import Testing
import W3C_CSS_Fonts
import W3C_CSS_Text
import W3C_CSS_Values

enum `CSS.Font.Defaults Tests` {}

extension `CSS.Font.Defaults Tests` {
    @Suite
    struct `Edge Case` {

        @Test(.timeLimit(.minutes(1)))
        func `prepare and current never observe a torn value under concurrent access`() async {
            let snapshotA: CSS.Font.Defaults = {
                var defaults = CSS.Font.Defaults.default
                let marker = CSS.Font(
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

            let snapshotB: CSS.Font.Defaults = {
                var defaults = CSS.Font.Defaults.default
                let marker = CSS.Font(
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

            defer { CSS.Font.Defaults._prepare(.default) }

            CSS.Font.Defaults._prepare(snapshotA)

            await withTaskGroup(of: Void.self) { group in
                for i in 0..<4_000 {
                    group.addTask {
                        CSS.Font.Defaults._prepare(
                            i.isMultiple(of: 2) ? snapshotA : snapshotB
                        )
                    }
                    group.addTask {
                        let observed = CSS.Font.Defaults.current
                        let matchesA =
                            observed.title == snapshotA.title && observed.body == snapshotA.body
                        let matchesB =
                            observed.title == snapshotB.title && observed.body == snapshotB.body
                        #expect(
                            matchesA || matchesB,
                            "observed a torn CSS.Font.Defaults mixing fields from two different prepared values"
                        )
                    }
                }
            }
        }
    }
}
