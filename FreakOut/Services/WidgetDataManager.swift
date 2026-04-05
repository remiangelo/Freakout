//
//  WidgetDataManager.swift
//  FreakOut
//

import Foundation
import WidgetKit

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
}

@Observable
final class WidgetDataManager {
    static let shared = WidgetDataManager()

    private let suiteName = "group.FreakOut.FreakOut"
    private let snapshotKey = "widget_snapshot"

    private var sharedDefaults: UserDefaults? {
        UserDefaults(suiteName: suiteName)
    }

    func updateWidget(from log: DailyLog?, streakDays: Int = 0) {
        let snapshot = WidgetSnapshot(
            date: .now,
            stressLevel: Int(log?.averageStress ?? 0),
            moodRaw: log?.latestMood?.rawValue ?? "neutral",
            moodEmoji: log?.latestMood?.emoji ?? "😐",
            sleepHours: log?.totalSleepHours ?? 0,
            steps: log?.totalSteps ?? 0,
            streakDays: streakDays
        )

        if let data = try? JSONEncoder().encode(snapshot) {
            sharedDefaults?.set(data, forKey: snapshotKey)
        }

        WidgetCenter.shared.reloadAllTimelines()
    }

    func loadSnapshot() -> WidgetSnapshot {
        guard let data = sharedDefaults?.data(forKey: snapshotKey),
              let snapshot = try? JSONDecoder().decode(WidgetSnapshot.self, from: data) else {
            return .placeholder
        }
        return snapshot
    }
}
