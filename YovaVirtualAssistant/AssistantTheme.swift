import SwiftUI

enum AssistantTheme {
    static let bgTop = Color(hex: "6A4B43")
    static let bgMid = Color(hex: "503730")
    static let bgBottom = Color(hex: "2E211D")

    static let cream = Color(hex: "F8E8DE")
    static let cream2 = Color(hex: "F1D7CB")
    static let peach = Color(hex: "E6B09D")
    static let amber = Color(hex: "FFB718")
    static let amber2 = Color(hex: "DA8E00")
    static let dark = Color(hex: "161211")
    static let dark2 = Color(hex: "302420")
    static let muted = Color(hex: "CDBAB1")
    static let warmWhite = Color(hex: "FAF1EC")

    static let background = LinearGradient(
        colors: [bgTop, bgMid, bgBottom],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let amberGradient = LinearGradient(
        colors: [amber, amber2],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static func condensed(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        switch weight {
        case .bold, .heavy, .black:
            return .custom("AvenirNextCondensed-Bold", size: size)
        case .semibold:
            return .custom("AvenirNextCondensed-DemiBold", size: size)
        default:
            return .custom("AvenirNextCondensed-Regular", size: size)
        }
    }
}

extension Color {
    init(hex: String) {
        let clean = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var value: UInt64 = 0
        Scanner(string: clean).scanHexInt64(&value)

        let r: UInt64
        let g: UInt64
        let b: UInt64

        if clean.count == 3 {
            r = ((value >> 8) & 0xF) * 17
            g = ((value >> 4) & 0xF) * 17
            b = (value & 0xF) * 17
        } else {
            r = (value >> 16) & 0xFF
            g = (value >> 8) & 0xFF
            b = value & 0xFF
        }

        self.init(
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255
        )
    }
}
