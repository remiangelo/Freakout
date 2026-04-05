//
//  SleepEntry.swift
//  FreakOut
//

import Foundation
import SwiftData

@Model
final class SleepEntry {
    var id: UUID
    var timestamp: Date
    var bedtime: Date
    var wakeTime: Date
    var quality: Int // 1-10
    var fromHealthKit: Bool
    var dailyLog: DailyLog?

    var durationHours: Double {
        wakeTime.timeIntervalSince(bedtime) / 3600.0
    }

    init(
        bedtime: Date = Calendar.current.date(bySettingHour: 23, minute: 0, second: 0, of: .now) ?? .now,
        wakeTime: Date = Calendar.current.date(bySettingHour: 7, minute: 0, second: 0, of: .now) ?? .now,
        quality: Int = 5,
        fromHealthKit: Bool = false,
        timestamp: Date = .now
    ) {
        self.id = UUID()
        self.timestamp = timestamp
        self.bedtime = bedtime
        self.wakeTime = wakeTime
        self.quality = min(10, max(1, quality))
        self.fromHealthKit = fromHealthKit
    }
}
