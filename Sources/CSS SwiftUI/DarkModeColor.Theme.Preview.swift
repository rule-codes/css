#if canImport(SwiftUI)
    import CSS_Theming
    import SwiftUI
    import W3C_CSS_Values

    extension DarkModeColor.Theme {
        struct Preview: SwiftUI.View {
            let theme: DarkModeColor.Theme
            @Environment(\.colorScheme) var colorScheme
        }
    }

    extension DarkModeColor.Theme.Preview {
        var body: some View {
            VStack(alignment: .leading, spacing: 24) {

                Section(
                    title: "Base Colors",
                    colors: [
                        ("Gray", theme.gray),
                        ("Blue", theme.blue),
                        ("Green", theme.green),
                        ("Purple", theme.purple),
                        ("Red", theme.red),
                        ("Yellow", theme.yellow),
                        ("Orange", theme.orange),
                        ("Teal", theme.teal),
                        ("Cyan", theme.cyan),
                        ("Pink", theme.pink),
                        ("Brown", theme.brown),
                    ],
                    colorScheme: colorScheme
                )

                Section(
                    title: "Neutral Colors",
                    colors: [
                        ("Black", theme.black),
                        ("Off Black", theme.off.black),
                        ("White", theme.white),
                        ("Off White", theme.off.white),
                        ("Neutral", theme.neutral),
                        ("Info", theme.info),
                    ],
                    colorScheme: colorScheme
                )

                Section(
                    title: "Text Colors",
                    colors: [
                        ("Primary", theme.text.primary),
                        ("Secondary", theme.text.secondary),
                        ("Tertiary", theme.text.tertiary),
                        ("Link", theme.text.link),
                        ("Link Hover", theme.text.hover),
                        ("Button", theme.text.button),
                        ("Error", theme.text.error),
                        ("Success", theme.text.success),
                        ("Warning", theme.text.warning),
                        ("Info", theme.text.info),
                        ("Neutral", theme.text.neutral),
                        ("Inverted", theme.text.inverted),
                        ("Disabled", theme.text.disabled),
                    ],
                    colorScheme: colorScheme
                )

                Section(
                    title: "Background Colors",
                    colors: [
                        ("Primary", theme.background.primary),
                        ("Secondary", theme.background.secondary),
                        ("Tertiary", theme.background.tertiary),
                        ("Elevated", theme.background.elevated),
                        ("Grouped", theme.background.grouped),
                        ("Selected", theme.background.selected),
                        ("Highlighted", theme.background.highlighted),
                        ("Button", theme.background.button),
                        ("Button Hover", theme.background.hover),
                        ("Error", theme.background.error),
                        ("Error Muted", theme.background.muted.error),
                        ("Success", theme.background.success),
                        ("Success Muted", theme.background.muted.success),
                        ("Warning", theme.background.warning),
                        ("Warning Muted", theme.background.muted.warning),
                        ("Info", theme.background.info),
                        ("Info Muted", theme.background.muted.info),
                        ("Neutral", theme.background.neutral),
                    ],
                    colorScheme: colorScheme
                )

                Section(
                    title: "Border Colors",
                    colors: [
                        ("Primary", theme.border.primary),
                        ("Secondary", theme.border.secondary),
                        ("Tertiary", theme.border.tertiary),
                        ("Selected", theme.border.selected),
                        ("Highlighted", theme.border.highlighted),
                        ("Hover", theme.border.hover),
                        ("Button", theme.border.button),
                        ("Error", theme.border.error),
                        ("Success", theme.border.success),
                        ("Warning", theme.border.warning),
                        ("Info", theme.border.info),
                        ("Info Muted", theme.border.muted.info),
                        ("Neutral", theme.border.neutral),
                    ],
                    colorScheme: colorScheme
                )

                Section(
                    title: "Branding Colors",
                    colors: [
                        ("Primary", theme.branding.primary),
                        ("Secondary", theme.branding.secondary),
                        ("Accent", theme.branding.accent),
                        ("Primary Subtle", theme.branding.subtle.primary),
                        ("Secondary Subtle", theme.branding.subtle.secondary),
                    ],
                    colorScheme: colorScheme
                )
            }
            .padding()

        }
    }

    extension DarkModeColor {

        func toSwiftUIColor(for colorScheme: SwiftUI.ColorScheme) -> SwiftUI.Color {
            let cssColor = colorScheme == .light ? self.light : self.dark

            switch cssColor {
            case .hex(let hexString):
                return SwiftUI.Color(hex: "\(hexString)")

            case .rgb(let red, let green, let blue):
                return SwiftUI.Color(
                    red: Double(red) / 255.0,
                    green: Double(green) / 255.0,
                    blue: Double(blue) / 255.0
                )

            case .rgba(let red, let green, let blue, let alpha):
                return SwiftUI.Color(
                    red: Double(red) / 255.0,
                    green: Double(green) / 255.0,
                    blue: Double(blue) / 255.0,
                    opacity: alpha
                )

            case .transparent:
                return SwiftUI.Color.clear

            default:

                return SwiftUI.Color.gray
            }
        }
    }

    extension SwiftUI.Color {

        init(hex: String) {
            let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
            var int: UInt64 = 0
            unsafe Scanner(string: hex).scanHexInt64(&int)
            let a: UInt64
            let r: UInt64
            let g: UInt64
            let b: UInt64
            switch hex.count {
            case 3:
                (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)

            case 6:
                (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)

            case 8:
                (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)

            default:
                (a, r, g, b) = (255, 0, 0, 0)
            }

            self.init(
                .sRGB,
                red: Double(r) / 255,
                green: Double(g) / 255,
                blue: Double(b) / 255,
                opacity: Double(a) / 255
            )
        }
    }

    #Preview("Default Theme") {
        ScrollView {
            HStack(spacing: nil) {
                DarkModeColor.Theme.Preview(theme: .default)
                DarkModeColor.Theme.Preview(theme: .apple)
                DarkModeColor.Theme.Preview(theme: .swift)
                DarkModeColor.Theme.Preview(theme: .github)
            }
        }
        .frame(height: 600)
    }

#endif
