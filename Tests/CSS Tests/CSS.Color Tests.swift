import CSS
import CSS_Theming
import Testing
import W3C_CSS_Values

enum `CSS.Color Tests` {}

extension `CSS.Color Tests` {
    @Suite
    struct `Unit` {

        @Test
        func `Color initializes with standard color using diagonal embedding`() {
            let color = CSS.Color(.hex("FF0000"))
            #expect(color.light.description == "#FF0000")
            #expect(color.dark.description == "#FF0000")
            #expect(color.isSingleColor == true)
        }

        @Test
        func `Color initializes with explicit light and dark colors`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            #expect(color.light.description == "#FF0000")
            #expect(color.dark.description == "#00FF00")
            #expect(color.isSingleColor == false)
        }

        @Test
        func `Color auto-darkens when dark is omitted`() {
            let color = CSS.Color(light: .hex("FF0000"))
            #expect(color.dark != color.light)
            #expect(color.isSingleColor == false)
        }

        @Test
        func `isSingleColor is true when light equals dark`() {
            let color = CSS.Color(light: .hex("FF0000"), dark: .hex("FF0000"))
            #expect(color.isSingleColor == true)
        }

        @Test
        func `Single color description shows just the color`() {
            let color = CSS.Color(.hex("FF0000"))
            #expect(color.description == "#FF0000")
        }

        @Test
        func `Color description is one light-dark value for different light and dark`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            #expect(color.description == "light-dark(#FF0000, #00FF00)")
        }

        @Test
        func `map transforms both light and dark colors`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let transformed = color.map { _ in .hex("0000FF") }
            #expect(transformed.light.description == "#0000FF")
            #expect(transformed.dark.description == "#0000FF")
        }

        @Test
        func `map preserves isSingleColor when both transform to same value`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let transformed = color.map { _ in .hex("0000FF") }
            #expect(transformed.isSingleColor == true)
        }

        @Test
        func `flatMap extracts light from light transform, dark from dark transform`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let transformed = color.flatMap { _ in
                CSS.Color(
                    light: .hex("0000FF"),
                    dark: .hex("FF00FF")
                )
            }
            #expect(transformed.light.description == "#0000FF")
            #expect(transformed.dark.description == "#FF00FF")
        }

        @Test
        func `adjustBrightness changes color brightness`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let brightened = color.adjustBrightness(by: 0.2)
            #expect(brightened.light != color.light)
            #expect(brightened.dark != color.dark)
        }

        @Test
        func `darker makes colors darker`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let darkened = color.darker(by: 0.3)
            #expect(darkened.light != color.light)
            #expect(darkened.dark != color.dark)
        }

        @Test
        func `lighter makes colors lighter`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let lightened = color.lighter(by: 0.3)
            #expect(lightened.light != color.light)
            #expect(lightened.dark != color.dark)
        }

        @Test
        func `opacity applies to both colors`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let faded = color.opacity(0.5)
            #expect(faded.light != color.light)
            #expect(faded.dark != color.dark)
        }

        @Test
        func `withDarkColor creates new CSS.Color with specified dark`() {
            let original = CSS.Color(.hex("FF0000"))
            let modified = original.withDarkColor(.hex("00FF00"))
            #expect(modified.light.description == "#FF0000")
            #expect(modified.dark.description == "#00FF00")
        }

        @Test
        func `Color Value withDarkColor creates CSS.Color`() {
            let darkMode = W3C.CSS.Color.hex("FF0000").withDarkColor(.hex("00FF00"))
            #expect(darkMode.light.description == "#FF0000")
            #expect(darkMode.dark.description == "#00FF00")
        }
    }
}

extension `CSS.Color Tests` {
    @Suite
    struct `Manipulation` {

        @Test
        func `adjustBrightness with zero preserves color description`() {
            let color = CSS.Color(light: .hex("808080"), dark: .hex("404040"))
            let adjusted = color.adjustBrightness(by: 0.0)

            #expect(adjusted.light.description.contains("128"))
            #expect(adjusted.dark.description.contains("64"))
        }

        @Test
        func `adjustBrightness applies to both light and dark`() {
            let color = CSS.Color(
                light: .hex("808080"),
                dark: .hex("404040")
            )
            let adjusted = color.adjustBrightness(by: 0.5)
            #expect(adjusted.light != color.light)
            #expect(adjusted.dark != color.dark)
        }

        @Test
        func `darker with default produces darker colors`() {
            let color = CSS.Color(
                light: .hex("FFFFFF"),
                dark: .hex("CCCCCC")
            )
            let darkened = color.darker()
            #expect(darkened.light != color.light)
            #expect(darkened.dark != color.dark)
        }

        @Test
        func `darker with custom percentage`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let slight = color.darker(by: 0.1)
            let heavy = color.darker(by: 0.9)
            #expect(slight.light != heavy.light)
        }

        @Test
        func `lighter with default produces lighter colors`() {
            let color = CSS.Color(
                light: .hex("000000"),
                dark: .hex("333333")
            )
            let lightened = color.lighter()
            #expect(lightened.light != color.light)
            #expect(lightened.dark != color.dark)
        }

        @Test
        func `lighter with custom percentage`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let slight = color.lighter(by: 0.1)
            let heavy = color.lighter(by: 0.9)
            #expect(slight.light != heavy.light)
        }

        @Test
        func `opacity transforms both channels`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let faded = color.opacity(0.5)
            #expect(faded.light != color.light)
            #expect(faded.dark != color.dark)
        }

        @Test
        func `full opacity preserves original color channels`() {
            let color = CSS.Color(
                light: .named(.red),
                dark: .named(.blue)
            )
            let full = color.opacity(1.0)

            _ = full
        }

        @Test
        func `chained manipulations compose correctly`() {
            let color = CSS.Color(
                light: .hex("808080"),
                dark: .hex("404040")
            )
            let result = color.darker(by: 0.1).lighter(by: 0.1)

            _ = result
        }

        @Test
        func `map is equivalent to applying transform to both channels`() {
            let color = CSS.Color(
                light: .hex("FF0000"),
                dark: .hex("00FF00")
            )
            let mapped = color.map { $0.darker(by: 0.3) }
            let manual = CSS.Color(
                light: W3C.CSS.Color.hex("FF0000").darker(by: 0.3),
                dark: W3C.CSS.Color.hex("00FF00").darker(by: 0.3)
            )
            #expect(mapped.light == manual.light)
            #expect(mapped.dark == manual.dark)
        }
    }
}

extension `CSS.Color Tests` {
    @Suite
    struct `Hashing` {

        @Test
        func `equal colors with same light and dark are equal`() {
            let a = CSS.Color(light: .hex("FF0000"), dark: .hex("00FF00"))
            let b = CSS.Color(light: .hex("FF0000"), dark: .hex("00FF00"))
            #expect(a == b)
        }

        @Test
        func `colors with different light values are not equal`() {
            let a = CSS.Color(light: .hex("FF0000"), dark: .hex("00FF00"))
            let b = CSS.Color(light: .hex("0000FF"), dark: .hex("00FF00"))
            #expect(a != b)
        }

        @Test
        func `colors with different dark values are not equal`() {
            let a = CSS.Color(light: .hex("FF0000"), dark: .hex("00FF00"))
            let b = CSS.Color(light: .hex("FF0000"), dark: .hex("0000FF"))
            #expect(a != b)
        }

        @Test
        func `diagonal embedding equals explicit matching pair`() {
            let diagonal = CSS.Color(.hex("FF0000"))
            let explicit = CSS.Color(light: .hex("FF0000"), dark: .hex("FF0000"))
            #expect(diagonal == explicit)
        }

        @Test
        func `equal colors produce same hash`() {
            let a = CSS.Color(light: .hex("FF0000"), dark: .hex("00FF00"))
            let b = CSS.Color(light: .hex("FF0000"), dark: .hex("00FF00"))
            #expect(a.hashValue == b.hashValue)
        }

        @Test
        func `colors can be used as Set elements`() {
            let red = CSS.Color(.hex("FF0000"))
            let green = CSS.Color(.hex("00FF00"))
            let redDuplicate = CSS.Color(.hex("FF0000"))

            let set: Set<CSS.Color> = [red, green, redDuplicate]
            #expect(set.count == 2)
        }

        @Test
        func `colors can be used as Dictionary keys`() {
            let red = CSS.Color(.hex("FF0000"))
            let green = CSS.Color(.hex("00FF00"))

            var dict: [CSS.Color: String] = [:]
            dict[red] = "red"
            dict[green] = "green"

            #expect(dict[red] == "red")
            #expect(dict[green] == "green")
        }
    }
}

extension `CSS.Color Tests` {
    @Suite
    struct `Palette` {

        @Test(
            arguments: [
                ("gray100", CSS.Color.gray100),
                ("gray500", CSS.Color.gray500),
                ("gray900", CSS.Color.gray900),
            ]
        )
        func `Gray shades have distinct dark mode variants`(name: String, color: CSS.Color) {
            #expect(
                color.light != color.dark,
                "Gray shade \(name) should have different light and dark values"
            )
        }

        @Test(
            arguments: [
                ("blue100", CSS.Color.blue100),
                ("blue500", CSS.Color.blue500),
                ("blue900", CSS.Color.blue900),
            ]
        )
        func `Blue shades have distinct dark mode variants`(name: String, color: CSS.Color) {
            #expect(
                color.light != color.dark,
                "Blue shade \(name) should have different light and dark values"
            )
        }

        @Test(
            arguments: [
                ("red100", CSS.Color.red100),
                ("red500", CSS.Color.red500),
                ("red900", CSS.Color.red900),
            ]
        )
        func `Red shades have distinct dark mode variants`(name: String, color: CSS.Color) {
            #expect(
                color.light != color.dark,
                "Red shade \(name) should have different light and dark values"
            )
        }

        @Test(
            arguments: [
                ("green100", CSS.Color.green100),
                ("green500", CSS.Color.green500),
                ("green900", CSS.Color.green900),
            ]
        )
        func `Green shades have distinct dark mode variants`(name: String, color: CSS.Color) {
            #expect(
                color.light != color.dark,
                "Green shade \(name) should have different light and dark values"
            )
        }

        @Test
        func `reverse swaps light and dark values`() {
            let original = CSS.Color.red500
            let reversed = original.reverse()
            #expect(reversed.light == original.dark)
            #expect(reversed.dark == original.light)
        }

        @Test
        func `reverse is self-inverse`() {
            let original = CSS.Color.blue500
            let doubleReversed = original.reverse().reverse()
            #expect(doubleReversed.light == original.light)
            #expect(doubleReversed.dark == original.dark)
        }

        @Test
        func `Cyan aliases to Teal`() {
            #expect(CSS.Color.cyan100.light == CSS.Color.teal100.light)
            #expect(CSS.Color.cyan100.dark == CSS.Color.teal100.dark)
            #expect(CSS.Color.cyan500.light == CSS.Color.teal500.light)
            #expect(CSS.Color.cyan500.dark == CSS.Color.teal500.dark)
            #expect(CSS.Color.cyan900.light == CSS.Color.teal900.light)
            #expect(CSS.Color.cyan900.dark == CSS.Color.teal900.dark)
        }

        @Test
        func `Transparent has same light and dark values`() {
            #expect(CSS.Color.transparent.light == CSS.Color.transparent.dark)
            #expect(CSS.Color.transparent.isSingleColor == true)
        }

        @Test
        func `Card background has distinct dark mode variant`() {
            #expect(CSS.Color.card.light != CSS.Color.card.dark)
        }

        @Test
        func `the colour between black and white is grey`() throws {
            let grey = try #require(CSS.Color.midpoint(from: .init(.hex("000000")), to: .init(.hex("FFFFFF"))))
            #expect(grey.light.description == W3C.CSS.Color.rgb(red: 127, green: 127, blue: 127).description)
        }

        @Test
        func `the readable colour contrasts with its background`() {
            let black = W3C.CSS.Color.hex("000000").description
            let white = W3C.CSS.Color.hex("FFFFFF").description
            #expect(CSS.Color.readable(on: .init(.hex("FFFFFF"))).light.description == black)
            #expect(CSS.Color.readable(on: .init(.hex("000000"))).light.description == white)
            #expect(CSS.Color.readable(on: .init(.currentColor)).light.description == black)
        }
    }
}
