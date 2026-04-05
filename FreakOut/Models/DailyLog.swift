//
//  DailyLog.swift
//  FreakOut
//

import Foundation
import SwiftData

@Model
final class DailyLog {
    var id: UUID
    var date: Date
    @Relationship(deleteRule: .cascade, inverse: \StressEntry.dailyLog)
    var stressEntries: [StressEntry]
    @Relationship(deleteRule: .cascade, inverse: \MoodEntry.dailyLog)
    var moodEntries: [MoodEntry]
    @Relationship(deleteRule: .cascade, inverse: \SleepEntry.dailyLog)
    var sleepEntries: [SleepEntry]
    @Relationship(deleteRule: .cascade, inverse: \ActivityEntry.dailyLog)
    var activityEntries: [ActivityEntry]

    var averageStress: Double {
        guard !stressEntries.isEmpty else { return 0 }
        return Double(stressEntries.reduce(0) { $0 + $1.level }) / Double(stressEntries.count)
    }

    var latestMood: MoodType? {
        moodEntries.sorted(by: { $0.timestamp > $1.timestamp }).first?.mood
    }

    var totalSleepHours: Double {
        sleepEntries.reduce(0.0) { $0 + $1.durationHours }
    }

    var totalSteps: Int {
        activityEntries.reduce(0) { $0 + $1.steps }
    }

    var totalWaterGlasses: Int {
        activityEntries.reduce(0) { $0 + $1.waterGlasses }
    }

    init(date: Date = .now) {
        self.id = UUID()
        self.date = Calendar.current.startOfDay(for: date)
        self.stressEntries = []
        self.moodEntries = []
        self.sleepEntries = []
        self.activityEntries = []
    }
}
