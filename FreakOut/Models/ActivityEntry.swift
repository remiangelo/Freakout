//
//  ActivityEntry.swift
//  FreakOut
//

import Foundation
import SwiftData

@Model
final class ActivityEntry {
    var id: UUID
    var timestamp: Date
    var exerciseType: String
    var exerciseMinutes: Int
    var steps: Int
    var waterGlasses: Int // 0-12
    var dailyLog: DailyLog?

    init(
        exerciseType: String = "",
        exerciseMinutes: Int = 0,
        steps: Int = 0,
        waterGlasses: Int = 0,
        timestamp: Date = .now
    ) {
        self.id = UUID()
        self.timestamp = timestamp
        self.exerciseType = exerciseType
        self.exerciseMinutes = max(0, exerciseMinutes)
        self.steps = max(0, steps)
        self.waterGlasses = min(12, max(0, waterGlasses))
    }
}
