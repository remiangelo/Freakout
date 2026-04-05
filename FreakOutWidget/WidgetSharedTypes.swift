//
//  WidgetSharedTypes.swift
//  FreakOutWidget
//

import SwiftUI

struct WidgetSnapshot: Codable {
    var date: Date
    var stressLevel: Int
    var moodRaw: String
    var moodEmoji: String
    var sleepHours: Double
    var steps: Int
    var streakDays: Int

    var mood: String { moodRaw.capitalized }

    static let placeholder = WidgetSnapshot(
        date: .now,
        stressLevel: 3,
        moodRaw: "calm",
        moodEmoji: "😌",
        sleepHours: 7.5,
        steps: 6500,
        streakDays: 5
    )

    static func load() -> WidgetSnapshot {
        guard let defaults = UserDefaults(suiteName: "group.FreakOut.FreakOut"),
              let data = defaults.data(forKey: "widget_snapshot"),
              let snapshot = try? JSONDecoder().decode(WidgetSnapshot.self, from: data) else {
            return .placeholder
        }
        return snapshot
    }
}

// Standalone retro colors for widget (no asset catalog dependency)
struct WidgetColors {
    static let nesRed = Color(red: 0.694, green: 0.204, blue: 0.145)
    static let nesOrange = Color(red: 0.910, green: 0.514, blue: 0.165)
    static let nesYellow = Color(red: 0.969, green: 0.835, blue: 0.114)
    static let nesGreen = Color(red: 0.416, green: 0.745, blue: 0.188)
    static let nesCyan = Color(red: 0.216, green: 0.580, blue: 0.431)
    static let nesBlue = Color(red: 0.188, green: 0.376, blue: 0.510)
    static let nesPurple = Color(red: 0.357, green: 0.192, blue: 0.518)
    static let nesMagenta = Color(red: 0.675, green: 0.196, blue: 0.443)
    static let nesWhite = Color(red: 0.988, green: 0.988, blue: 0.988)
    static let nesBlack = Color(red: 0.031, green: 0.031, blue: 0.031)
    static let nesLightGray = Color(red: 0.737, green: 0.737, blue: 0.737)
    static let nesDarkGray = Color(red: 0.376, green: 0.376, blue: 0.376)

    static func stressColor(level: Int) -> Color {
        switch level {
        case 1...3: return nesGreen
        case 4...6: return nesYellow
        case 7...10: return nesRed
        default: return nesLightGray
        }
    }

    static func moodColor(_ moodRaw: String) -> Color {
        switch moodRaw {
        case "happy": return nesGreen
        case "calm": return nesCyan
        case "neutral": return nesLightGray
        case "anxious": return nesYellow
        case "sad": return nesBlue
        case "angry": return nesRed
        case "tired": return nesPurple
        case "energetic": return nesOrange
        case "stressed": return nesMagenta
        default: return nesLightGray
        }
    }
}
