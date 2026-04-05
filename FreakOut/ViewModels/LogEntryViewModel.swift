//
//  LogEntryViewModel.swift
//  FreakOut
//

import Foundation
import SwiftData

@Observable
final class LogEntryViewModel {
    // Navigation
    var currentStep = 0
    var totalSteps = 5
    var isSaving = false
    var didSave = false

    // Stress
    var stressLevel: Int = 5
    var selectedTriggers: Set<StressTrigger> = []
    var selectedSymptoms: Set<SymptomType> = []

    // Mood
    var selectedMood: MoodType = .neutral
    var energyLevel: Int = 5

    // Sleep
    var bedtime: Date = {
        var comps = Calendar.current.dateComponents([.year, .month, .day], from: .now)
        comps.day! -= 1
        comps.hour = 23
        comps.minute = 0
        return Calendar.current.date(from: comps) ?? .now
    }()
    var wakeTime: Date = {
        var comps = Calendar.current.dateComponents([.year, .month, .day], from: .now)
        comps.hour = 7
        comps.minute = 0
        return Calendar.current.date(from: comps) ?? .now
    }()
    var sleepQuality: Int = 5
    var importFromHealthKit = false

    // Activity
    var exerciseType: String = ""
    var exerciseMinutes: Int = 0
    var steps: Int = 0
    var waterGlasses: Int = 0

    // Notes
    var notes: String = ""

    var sleepDuration: Double {
        let interval = wakeTime.timeIntervalSince(bedtime)
        return max(0, interval / 3600.0)
    }

    var canGoNext: Bool {
        currentStep < totalSteps - 1
    }

    var canGoBack: Bool {
        currentStep > 0
    }

    func next() {
        if canGoNext { currentStep += 1 }
    }

    func back() {
        if canGoBack { currentStep -= 1 }
    }

    func save(context: ModelContext) {
        isSaving = true

        let startOfDay = Calendar.current.startOfDay(for: .now)
        let endOfDay = Calendar.current.date(byAdding: .day, value: 1, to: startOfDay)!

        let descriptor = FetchDescriptor<DailyLog>(
            predicate: #Predicate { $0.date >= startOfDay && $0.date < endOfDay }
        )
        let existingLog = (try? context.fetch(descriptor))?.first

        let log = existingLog ?? DailyLog(date: .now)
        if existingLog == nil {
            context.insert(log)
        }

        // Stress entry
        let stressEntry = StressEntry(
            level: stressLevel,
            triggers: Array(selectedTriggers),
            symptoms: Array(selectedSymptoms),
            notes: notes
        )
        stressEntry.dailyLog = log
        context.insert(stressEntry)

        // Mood entry
        let moodEntry = MoodEntry(
            mood: selectedMood,
            energyLevel: energyLevel,
            notes: notes
        )
        moodEntry.dailyLog = log
        context.insert(moodEntry)

        // Sleep entry
        let sleepEntry = SleepEntry(
            bedtime: bedtime,
            wakeTime: wakeTime,
            quality: sleepQuality,
            fromHealthKit: importFromHealthKit
        )
        sleepEntry.dailyLog = log
        context.insert(sleepEntry)

        // Activity entry
        let activityEntry = ActivityEntry(
            exerciseType: exerciseType,
            exerciseMinutes: exerciseMinutes,
            steps: steps,
            waterGlasses: waterGlasses
        )
        activityEntry.dailyLog = log
        context.insert(activityEntry)

        try? context.save()

        // Update widget
        WidgetDataManager.shared.updateWidget(from: log)

        isSaving = false
        didSave = true
    }

    func reset() {
        currentStep = 0
        stressLevel = 5
        selectedTriggers = []
        selectedSymptoms = []
        selectedMood = .neutral
        energyLevel = 5
        sleepQuality = 5
        exerciseType = ""
        exerciseMinutes = 0
        steps = 0
        waterGlasses = 0
        notes = ""
        importFromHealthKit = false
        didSave = false
    }
}
