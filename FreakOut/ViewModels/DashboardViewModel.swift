//
//  DashboardViewModel.swift
//  FreakOut
//

import Foundation
import SwiftData
import SwiftUI

@Observable
final class DashboardViewModel {
    var todayLog: DailyLog?
    var streakDays: Int = 0
    var greeting: String = ""
    var isLoading = false

    private let healthKit = HealthKitManager.shared
    private let widgetManager = WidgetDataManager.shared

    var todayStress: Int {
        Int(todayLog?.averageStress ?? 0)
    }

    var todayMood: MoodType {
        todayLog?.latestMood ?? .neutral
    }

    var todaySleepHours: Double {
        todayLog?.totalSleepHours ?? 0
    }

    var todaySteps: Int {
        todayLog?.totalSteps ?? healthKit.todaySteps
    }

    var todayWater: Int {
        todayLog?.totalWaterGlasses ?? 0
    }

    func load(context: ModelContext) async {
        isLoading = true
        updateGreeting()
        fetchTodayLog(context: context)
        calculateStreak(context: context)
        await healthKit.refreshAll()
        widgetManager.updateWidget(from: todayLog, streakDays: streakDays)
        isLoading = false
    }

    func refresh(context: ModelContext) async {
        fetchTodayLog(context: context)
        calculateStreak(context: context)
        await healthKit.refreshAll()
        widgetManager.updateWidget(from: todayLog, streakDays: streakDays)
    }

    private func fetchTodayLog(context: ModelContext) {
        let startOfDay = Calendar.current.startOfDay(for: .now)
        let endOfDay = Calendar.current.date(byAdding: .day, value: 1, to: startOfDay)!

        let descriptor = FetchDescriptor<DailyLog>(
            predicate: #Predicate { $0.date >= startOfDay && $0.date < endOfDay },
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )

        todayLog = (try? context.fetch(descriptor))?.first
    }

    private func calculateStreak(context: ModelContext) {
        let descriptor = FetchDescriptor<DailyLog>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )

        guard let logs = try? context.fetch(descriptor) else {
            streakDays = 0
            return
        }

        var streak = 0
        var checkDate = Calendar.current.startOfDay(for: .now)

        for log in logs {
            let logDate = Calendar.current.startOfDay(for: log.date)
            if logDate == checkDate {
                streak += 1
                checkDate = Calendar.current.date(byAdding: .day, value: -1, to: checkDate)!
            } else if logDate < checkDate {
                break
            }
        }

        streakDays = streak
    }

    private func updateGreeting() {
        let hour = Calendar.current.component(.hour, from: .now)
        switch hour {
        case 5..<12: greeting = "GOOD MORNING!"
        case 12..<17: greeting = "GOOD AFTERNOON!"
        case 17..<22: greeting = "GOOD EVENING!"
        default: greeting = "LATE NIGHT?"
        }
    }
}
