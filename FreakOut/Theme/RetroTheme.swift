//
//  RetroTheme.swift
//  FreakOut
//

import SwiftUI

@Observable
final class RetroTheme {
    var isDarkMode: Bool = false

    var accentColor: Color {
        isDarkMode ? RetroColors.neonCyan : RetroColors.nesGreen
    }

    var backgroundColor: Color {
        isDarkMode ? RetroColors.neonDark : RetroColors.nesWhite
    }

    var surfaceColor: Color {
        isDarkMode ? RetroColors.neonGlow : .white
    }

    var textPrimary: Color {
        isDarkMode ? RetroColors.neonWhite : RetroColors.nesBlack
    }

    var textSecondary: Color {
        isDarkMode ? RetroColors.nesLightGray : RetroColors.nesDarkGray
    }

    func moodColor(_ mood: MoodType) -> Color {
        if isDarkMode {
            switch mood {
            case .happy: return RetroColors.neonGreen
            case .calm: return RetroColors.neonCyan
            case .neutral: return RetroColors.neonWhite
            case .anxious: return RetroColors.neonYellow
            case .sad: return RetroColors.neonBlue
            case .angry: return RetroColors.neonRed
            case .tired: return RetroColors.neonPurple
            case .energetic: return RetroColors.neonOrange
            case .stressed: return RetroColors.neonMagenta
            }
        } else {
            return mood.color
        }
    }

    func stressColor(level: Int) -> Color {
        let base = RetroColors.stressColor(level: level)
        if isDarkMode {
            switch level {
            case 1...3: return RetroColors.neonGreen
            case 4...6: return RetroColors.neonYellow
            case 7...10: return RetroColors.neonRed
            default: return base
            }
        }
        return base
    }
}

struct RetroThemeKey: EnvironmentKey {
    static let defaultValue = RetroTheme()
}

extension EnvironmentValues {
    var retroTheme: RetroTheme {
        get { self[RetroThemeKey.self] }
        set { self[RetroThemeKey.self] = newValue }
    }
}
