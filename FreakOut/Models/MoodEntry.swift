//
//  MoodEntry.swift
//  FreakOut
//

import Foundation
import SwiftData

@Model
final class MoodEntry {
    var id: UUID
    var timestamp: Date
    var moodRaw: String
    var energyLevel: Int // 1-10
    var notes: String
    var dailyLog: DailyLog?

    var mood: MoodType {
        get { MoodType(rawValue: moodRaw) ?? .neutral }
        set { moodRaw = newValue.rawValue }
    }

    init(
        mood: MoodType = .neutral,
        energyLevel: Int = 5,
        notes: String = "",
        timestamp: Date = .now
    ) {
        self.id = UUID()
        self.timestamp = timestamp
        self.moodRaw = mood.rawValue
        self.energyLevel = min(10, max(1, energyLevel))
        self.notes = notes
    }
}
