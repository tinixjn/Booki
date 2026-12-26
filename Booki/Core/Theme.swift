import SwiftUI

extension Color {
    // Твоя палітра Soft Summer для Booki
    static let bookiBackground = Color(hex: "f7efe1")
    static let bookiOlive      = Color(hex: "808063")
    static let bookiSage       = Color(hex: "c0c294")
    static let bookiSand       = Color(hex: "dabc9a")
    static let bookiText       = Color(hex: "3c302c")
    static let bookiGold       = Color(hex: "cdba7f")
    
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

extension Font {
    static func bookiFont(size: CGFloat) -> Font {
        return .custom("ShantellSans-Italic-VariableFont_BNCE,INFM,SPAC,wght", size: size)
    }
}