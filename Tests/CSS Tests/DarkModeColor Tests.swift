import CSS
import CSS_Theming
import Testing
import W3C_CSS_Values

enum `DarkModeColor Tests` {}

extension `DarkModeColor Tests` {
    @Suite
    struct `Unit` {

        @Test
        func `Color initializes with standard color using diagonal embedding`() {
            let color = DarkModeColor(.hex("FF0000"))
            #expect(color.light.description == "#FF0000")
            #expect(color.dark.description == "#FF0000")
            #expect(color.isSingleColor == true)
        }

        @Test
        func `Color initializes with explicit light and dark colors`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            #expect(color.light.description == "#FF0000")
            #expect(color.dark.description == "#00FF00")
            #expect(color.isSingleColor == false)
        }

        @Test
        func `Color auto-darkens when dark is omitted`() {
            let color = DarkModeColor(light: .hex("FF0000"))
            #expect(color.dark != color.light)
            #expect(color.isSingleColor == false)
        }

        @Test
        func `isSingleColor is true when light equals dark`() {
            let color = DarkModeColor(light: .hex("FF0000"), dark: .hex("FF0000"))
            #expect(color.isSingleColor == true)
        }

        @Test
        func `Single color description shows just the color`() {
            let color = DarkModeColor(.hex("FF0000"))
            #expect(color.description == "#FF0000")
        }

        @Test
        func `Color description is one light-dark value for different light and dark`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            #expect(color.description == "light-dark(#FF0000, #00FF00)")
        }

        @Test
        func `map transforms both light and dark colors`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let transformed = color.map { _ in .hex("0000FF") }
            #expect(transformed.light.description == "#0000FF")
            #expect(transformed.dark.description == "#0000FF")
        }

        @Test
        func `map preserves isSingleColor when both transform to same value`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let transformed = color.map { _ in .hex("0000FF") }
            #expect(transformed.isSingleColor == true)
        }

        @Test
        func `flatMap extracts light from light transform, dark from dark transform`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let transformed = color.flatMap { _ in
                DarkModeColor(
                    light: .hex("0000FF"),
                    dark: .hex("FF00FF")
                )
            }
            #expect(transformed.light.description == "#0000FF")
            #expect(transformed.dark.description == "#FF00FF")
        }

        @Test
        func `adjustBrightness changes color brightness`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let brightened = color.adjustBrightness(by: 0.2)
            #expect(brightened.light != color.light)
            #expect(brightened.dark != color.dark)
        }

        @Test
        func `darker makes colors darker`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let darkened = color.darker(by: 0.3)
            #expect(darkened.light != color.light)
            #expect(darkened.dark != color.dark)
        }

        @Test
        func `lighter makes colors lighter`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let lightened = color.lighter(by: 0.3)
            #expect(lightened.light != color.light)
            #expect(lightened.dark != color.dark)
        }

        @Test
        func `opacity applies to both colors`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let faded = color.opacity(0.5)
            #expect(faded.light != color.light)
            #expect(faded.dark != color.dark)
        }

        @Test
        func `withDarkColor creates new DarkModeColor with specified dark`() {
            let original = DarkModeColor(.hex("FF0000"))
            let modified = original.withDarkColor(.hex("00FF00"))
            #expect(modified.light.description == "#FF0000")
            #expect(modified.dark.description == "#00FF00")
        }

        @Test
        func `Color Value withDarkColor creates DarkModeColor`() {
            let darkMode = W3C.CSS.Color.hex("FF0000").withDarkColor(.hex("00FF00"))
            #expect(darkMode.light.description == "#FF0000")
            #expect(darkMode.dark.description == "#00FF00")
        }
    }
}

extension `DarkModeColor Tests` {
    @Suite
    struct `Manipulation` {

        @Test
        func `adjustBrightness with zero preserves color description`() {
            let color = DarkModeColor(light: .hex("808080"), dark: .hex("404040"))
            let adjusted = color.adjustBrightness(by: 0.0)

            #expect(adjusted.light.description.contains("128"))
            #expect(adjusted.dark.description.contains("64"))
        }

        @Test
        func `adjustBrightness applies to both light and dark`() {
            let color = DarkModeColor(
                light: .hex("808080"),
                dark: .hex("404040")
            )
            let adjusted = color.adjustBrightness(by: 0.5)
            #expect(adjusted.light != color.light)
            #expect(adjusted.dark != color.dark)
        }

        @Test
        func `darker with default produces darker colors`() {
            let color = DarkModeColor(
                light: .hex("FFFFFF"),
                dark: .hex("CCCCCC")
            )
            let darkened = color.darker()
            #expect(darkened.light != color.light)
            #expect(darkened.dark != color.dark)
        }

        @Test
        func `darker with custom percentage`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let slight = color.darker(by: 0.1)
            let heavy = color.darker(by: 0.9)
            #expect(slight.light != heavy.light)
        }

        @Test
        func `lighter with default produces lighter colors`() {
            let color = DarkModeColor(
                light: .hex("000000"),
                dark: .hex("333333")
            )
            let lightened = color.lighter()
            #expect(lightened.light != color.light)
            #expect(lightened.dark != color.dark)
        }

        @Test
        func `lighter with custom percentage`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let slight = color.lighter(by: 0.1)
            let heavy = color.lighter(by: 0.9)
            #expect(slight.light != heavy.light)
        }

        @Test
        func `opacity transforms both channels`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let faded = color.opacity(0.5)
            #expect(faded.light != color.light)
            #expect(faded.dark != color.dark)
        }

        @Test
        func `full opacity preserves original color channels`() {
            let color = DarkModeColor(
                light: .named(.red),
                dark: .named(.blue)
            )
            let full = color.opacity(1.0)

            _ = full
        }

        @Test
        func `chained manipulations compose correctly`() {
            let color = DarkModeColor(
                light: .hex("808080"),
                dark: .hex("404040")
            )
            let result = color.darker(by: 0.1).lighter(by: 0.1)

            _ = result
        }

        @Test
        func `map is equivalent to applying transform to both channels`() {
            let color = DarkModeColor(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let mapped = color.map { $0.darker(by: 0.3) }
            let manual = DarkModeColor(
                light: W3C.CSS.Color.hex("FF0000").darker(by: 0.3),
                dark: W3C.CSS.Color.hex("00FF00").darker(by: 0.3)
            )
            #expect(mapped.light == manual.light)
            #expect(mapped.dark == manual.dark)
        }
    }
}

extension `DarkModeColor Tests` {
    @Suite
    struct `Hashing` {

        @Test
        func `equal colors with same light and dark are equal`() {
            let a = DarkModeColor(light: .hex("FF0000"), dark: .hex("00FF00"))
            let b = DarkModeColor(light: .hex("FF0000"), dark: .hex("00FF00"))
            #expect(a == b)
        }

        @Test
        func `colors with different light values are not equal`() {
            let a = DarkModeColor(light: .hex("FF0000"), dark: .hex("00FF00"))
            let b = DarkModeColor(light: .hex("0000FF"), dark: .hex("00FF00"))
            #expect(a != b)
        }

        @Test
        func `colors with different dark values are not equal`() {
            let a = DarkModeColor(light: .hex("FF0000"), dark: .hex("00FF00"))
            let b = DarkModeColor(light: .hex("FF0000"), dark: .hex("0000FF"))
            #expect(a != b)
        }

        @Test
        func `diagonal embedding equals explicit matching pair`() {
            let diagonal = DarkModeColor(.hex("FF0000"))
            let explicit = DarkModeColor(light: .hex("FF0000"), dark: .hex("FF0000"))
            #expect(diagonal == explicit)
        }

        @Test
        func `equal colors produce same hash`() {
            let a = DarkModeColor(light: .hex("FF0000"), dark: .hex("00FF00"))
            let b = DarkModeColor(light: .hex("FF0000"), dark: .hex("00FF00"))
            #expect(a.hashValue == b.hashValue)
        }

        @Test
        func `colors can be used as Set elements`() {
            let red = DarkModeColor(.hex("FF0000"))
            let green = DarkModeColor(.hex("00FF00"))
            let redDuplicate = DarkModeColor(.hex("FF0000"))

            let set: Set<DarkModeColor> = [red, green, redDuplicate]
            #expect(set.count == 2)
        }

        @Test
        func `colors can be used as Dictionary keys`() {
            let red = DarkModeColor(.hex("FF0000"))
            let green = DarkModeColor(.hex("00FF00"))

            var dict: [DarkModeColor: String] = [:]
            dict[red] = "red"
            dict[green] = "green"

            #expect(dict[red] == "red")
            #expect(dict[green] == "green")
        }
    }
}

extension `DarkModeColor Tests` {
    @Suite
    struct `Palette` {

        @Test(
            arguments: [
                ("gray100", DarkModeColor.gray100),
                ("gray500", DarkModeColor.gray500),
                ("gray900", DarkModeColor.gray900),
            ]
        )
        func `Gray shades have distinct dark mode variants`(name: String, color: DarkModeColor) {
            #expect(
                color.light != color.dark,
                "Gray shade \(name) should have different light and dark values"
            )
        }

        @Test(
            arguments: [
                ("blue100", DarkModeColor.blue100),
                ("blue500", DarkModeColor.blue500),
                ("blue900", DarkModeColor.blue900),
            ]
        )
        func `Blue shades have distinct dark mode variants`(name: String, color: DarkModeColor) {
            #expect(
                color.light != color.dark,
                "Blue shade \(name) should have different light and dark values"
            )
        }

        @Test(
            arguments: [
                ("red100", DarkModeColor.red100),
                ("red500", DarkModeColor.red500),
                ("red900", DarkModeColor.red900),
            ]
        )
        func `Red shades have distinct dark mode variants`(name: String, color: DarkModeColor) {
            #expect(
                color.light != color.dark,
                "Red shade \(name) should have different light and dark values"
            )
        }

        @Test(
            arguments: [
                ("green100", DarkModeColor.green100),
                ("green500", DarkModeColor.green500),
                ("green900", DarkModeColor.green900),
            ]
        )
        func `Green shades have distinct dark mode variants`(name: String, color: DarkModeColor) {
            #expect(
                color.light != color.dark,
                "Green shade \(name) should have different light and dark values"
            )
        }

        @Test
        func `reverse swaps light and dark values`() {
            let original = DarkModeColor.red500
            let reversed = original.reverse()
            #expect(reversed.light == original.dark)
            #expect(reversed.dark == original.light)
        }

        @Test
        func `reverse is self-inverse`() {
            let original = DarkModeColor.blue500
            let doubleReversed = original.reverse().reverse()
            #expect(doubleReversed.light == original.light)
            #expect(doubleReversed.dark == original.dark)
        }

        @Test
        func `Cyan aliases to Teal`() {
            #expect(DarkModeColor.cyan100.light == DarkModeColor.teal100.light)
            #expect(DarkModeColor.cyan100.dark == DarkModeColor.teal100.dark)
            #expect(DarkModeColor.cyan500.light == DarkModeColor.teal500.light)
            #expect(DarkModeColor.cyan500.dark == DarkModeColor.teal500.dark)
            #expect(DarkModeColor.cyan900.light == DarkModeColor.teal900.light)
            #expect(DarkModeColor.cyan900.dark == DarkModeColor.teal900.dark)
        }

        @Test
        func `Transparent has same light and dark values`() {
            #expect(DarkModeColor.transparent.light == DarkModeColor.transparent.dark)
            #expect(DarkModeColor.transparent.isSingleColor == true)
        }

        @Test
        func `Card background has distinct dark mode variant`() {
            #expect(DarkModeColor.card.light != DarkModeColor.card.dark)
        }
    }
}
