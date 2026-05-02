import SwiftUI

extension Color {
    static let ink     = Color(red: 0.110, green: 0.086, blue: 0.071)
    static let parchment = Color(red: 0.961, green: 0.941, blue: 0.910)
    static let gold    = Color(red: 0.722, green: 0.576, blue: 0.353)
    static let goldLight = Color(red: 0.831, green: 0.706, blue: 0.510)
    static let blush   = Color(red: 0.788, green: 0.565, blue: 0.541)
    static let sage    = Color(red: 0.478, green: 0.608, blue: 0.486)
    static let dusk    = Color(red: 0.420, green: 0.376, blue: 0.502)
    static let warm    = Color(red: 0.980, green: 0.969, blue: 0.949)
    static let muted   = Color(red: 0.604, green: 0.561, blue: 0.510)
    static let border  = Color(red: 0.722, green: 0.576, blue: 0.353).opacity(0.18)
    static let charcoal = Color(red: 0.416, green: 0.373, blue: 0.322)
}

enum AppFont {
    static func cormorant(size: CGFloat, italic: Bool = false) -> Font {
        let name = italic ? "CormorantGaramond-Italic" : "CormorantGaramond-Regular"
        return .custom(name, size: size)
    }

    static func crimson(size: CGFloat) -> Font {
        .custom("CrimsonPro-Regular", size: size)
    }
}

struct PillButtonModifier: ViewModifier {
    let color: Color

    func body(content: Content) -> some View {
        content
            .font(.system(size: 10))
            .kerning(2)
            .foregroundColor(color)
            .padding(.horizontal, 16)
            .padding(.vertical, 7)
            .overlay(RoundedRectangle(cornerRadius: 100).stroke(color))
    }
}

extension View {
    func pillStyle(color: Color = .gold) -> some View {
        modifier(PillButtonModifier(color: color))
    }
}
