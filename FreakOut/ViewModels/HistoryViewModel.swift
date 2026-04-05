//
//  HistoryViewModel.swift
//  FreakOut
//

import Foundation
import SwiftData

@Observable
final class HistoryViewModel {
    var timeRange: TimeRange = .week
    var chartType: ChartType = .trend
    var isLoading = false

    var stressData: [(date: Date, value: Double)] = []
    var moodData: [(date: Date, mood: MoodType)] = []
    var sleepData: [(date: Date, hours: Double)] = []
    var heatmapData: [Date: Double] = [:]

    // Weekly report
    var averageStress: Double = 0
    var averageSleep: Double = 0
    var topTriggers: [(trigger: StressTrigger, count: Int)] = []
    var moodDistribution: [(mood: MoodType, count: Int)] = []

    enum TimeRange: String, CaseIterable {
        case week = "7D"
        case month = "30D"
        case quarter = "90D"
    }

    enum ChartType: String, CaseIterable {
        case trend = "Trend"
        case heatmap = "Heatmap"
        case report = "Report"
    }

    var startDate: Date {
        let days: Int
        switch timeRange {
        case .week: days = -7
        case .month: days = -30
        case .quarter: days = -90
        }
        return Calendar.current.date(byAdding: .day, value: days, to: .now) ?? .now
    }

    func load(context: ModelContext) {
        isLoading = true
        fetchData(context: context)
        isLoading = false
    }

    private func fetchData(context: ModelContext) {
        let start = startDate
        let descriptor = FetchDescriptor<DailyLog>(
            predicate: #Predicate { $0.date >= start },
            sortBy: [SortDescriptor(\.date)]
        )

        guard let logs = try? context.fetch(descriptor) else { return }

        // Stress trend
        stressData = logs.map { (date: $0.date, value: $0.averageStress) }

        // Mood data
        moodData = logs.compactMap { log in
            guard let mood = log.latestMood else { return nil }
            return (date: log.date, mood: mood)
        }

        // Sleep data
        sleepData = logs.map { (date: $0.date, hours: $0.totalSleepHours) }

        // Heatmap (stress level per day)
        heatmapData = [:]
        for log in logs {
            let day = Calendar.current.startOfDay(for: log.date)
            heatmapData[day] = log.averageStress
        }

        // Stats
        if !logs.isEmpty {
            averageStress = logs.reduce(0.0) { $0 + $1.averageStress } / Double(logs.count)
            let sleepLogs = logs.filter { $0.totalSleepHours > 0 }
            averageSleep = sleepLogs.isEmpty ? 0 : sleepLogs.reduce(0.0) { $0 + $1.totalSleepHours } / Double(sleepLogs.count)
        }

        // Top triggers
        var triggerCounts: [StressTrigger: Int] = [:]
        for log in logs {
            for entry in log.stressEntries {
                for trigger in entry.triggers {
                    triggerCounts[trigger, default: 0] += 1
                }
            }
        }
        topTriggers = triggerCounts.sorted { $0.value > $1.value }.prefix(5).map { ($0.key, $0.value) }

        // Mood distribution
        var moodCounts: [MoodType: Int] = [:]
        for log in logs {
            for entry in log.moodEntries {
                moodCounts[entry.mood, default: 0] += 1
            }
        }
        moodDistribution = moodCounts.sorted { $0.value > $1.value }.map { ($0.key, $0.value) }
    }
}
