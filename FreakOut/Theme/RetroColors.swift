//
//  RetroColors.swift
//  FreakOut
//

import SwiftUI

struct RetroColors {
    // NES Palette - Classic
    static let nesRed = Color(hex: 0xB13425)
    static let nesOrange = Color(hex: 0xE8832A)
    static let nesYellow = Color(hex: 0xF7D51D)
    static let nesGreen = Color(hex: 0x6ABE30)
    static let nesCyan = Color(hex: 0x37946E)
    static let nesBlue = Color(hex: 0x306082)
    static let nesPurple = Color(hex: 0x5B3184)
    static let nesMagenta = Color(hex: 0xAC3271)
    static let nesWhite = Color(hex: 0xFCFCFC)
    static let nesLightGray = Color(hex: 0xBCBCBC)
    static let nesDarkGray = Color(hex: 0x606060)
    static let nesBlack = Color(hex: 0x080808)

    // Neon Dark Mode Variants
    static let neonRed = Color(hex: 0xFF4466)
    static let neonOrange = Color(hex: 0xFF8844)
    static let neonYellow = Color(hex: 0xFFEE44)
    static let neonGreen = Color(hex: 0x44FF88)
    static let neonCyan = Color(hex: 0x44FFDD)
    static let neonBlue = Color(hex: 0x4488FF)
    static let neonPurple = Color(hex: 0x8844FF)
    static let neonMagenta = Color(hex: 0xFF44BB)
    static let neonWhite = Color(hex: 0xF0F0FF)
    static let neonGlow = Color(hex: 0x1A1A2E)
    static let neonDark = Color(hex: 0x0F0F1A)
    static let neonMid = Color(hex: 0x252540)

    // Semantic
    static let stressLow = nesGreen
    static let stressMed = nesYellow
    static let stressHigh = nesRed
    static let sleepGood = nesCyan
    static let sleepBad = nesPurple
    static let energyHigh = nesOrange
    static let energyLow = nesBlue

    // Adaptive colors
    static func adaptive(light: Color, dark: Color) -> Color {
        Color(UIColor { traits in
            traits.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
        })
    }

    static var background: Color {
        adaptive(light: nesWhite, dark: neonDark)
    }

    static var surface: Color {
        adaptive(light: .white, dark: neonGlow)
    }

    static var textPrimary: Color {
        adaptive(light: nesBlack, dark: neonWhite)
    }

    static var textSecondary: Color {
        adaptive(light: nesDarkGray, dark: nesLightGray)
    }

    static var pixelBorder: Color {
        adaptive(light: nesBlack.opacity(0.3), dark: neonWhite.opacity(0.15))
    }

    static func stressColor(level: Int) -> Color {
        switch level {
        case 1...3: return stressLow
        case 4...6: return stressMed
        case 7...10: return stressHigh
        default: return nesLightGray
        }
    }
}

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}
