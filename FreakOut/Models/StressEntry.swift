//
//  StressEntry.swift
//  FreakOut
//

import Foundation
import SwiftData

@Model
final class StressEntry {
    var id: UUID
    var timestamp: Date
    var level: Int // 1-10
    var triggersRaw: [String]
    var symptomsRaw: [String]
    var notes: String
    var dailyLog: DailyLog?

    var triggers: [StressTrigger] {
        get { triggersRaw.compactMap { StressTrigger(rawValue: $0) } }
        set { triggersRaw = newValue.map(\.rawValue) }
    }

    var symptoms: [SymptomType] {
        get { symptomsRaw.compactMap { SymptomType(rawValue: $0) } }
        set { symptomsRaw = newValue.map(\.rawValue) }
    }

    init(
        level: Int = 5,
        triggers: [StressTrigger] = [],
        symptoms: [SymptomType] = [],
        notes: String = "",
        timestamp: Date = .now
    ) {
        self.id = UUID()
        self.timestamp = timestamp
        self.level = min(10, max(1, level))
        self.triggersRaw = triggers.map(\.rawValue)
        self.symptomsRaw = symptoms.map(\.rawValue)
        self.notes = notes
    }
}
