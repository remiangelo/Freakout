//
//  SettingsViewModel.swift
//  FreakOut
//

import Foundation
import SwiftData

@Observable
final class SettingsViewModel {
    var healthKitEnabled = false
    var notificationsEnabled = false
    var morningReminder = true
    var eveningReminder = true
    var morningTime = Date.from(hour: 9, minute: 0)
    var eveningTime = Date.from(hour: 21, minute: 0)

    private let healthKit = HealthKitManager.shared
    private let notifications = NotificationManager.shared

    func load() {
        healthKitEnabled = healthKit.isAuthorized
        notificationsEnabled = notifications.isAuthorized
        morningReminder = notifications.morningReminderEnabled
        eveningReminder = notifications.eveningReminderEnabled
    }

    func requestHealthKit() async {
        healthKitEnabled = await healthKit.requestAuthorization()
    }

    func requestNotifications() async {
        notificationsEnabled = await notifications.requestAuthorization()
        if notificationsEnabled {
            notifications.scheduleReminders()
        }
    }

    func updateReminders() {
        notifications.morningReminderEnabled = morningReminder
        notifications.eveningReminderEnabled = eveningReminder
        notifications.morningTime = Calendar.current.dateComponents([.hour, .minute], from: morningTime)
        notifications.eveningTime = Calendar.current.dateComponents([.hour, .minute], from: eveningTime)
        notifications.scheduleReminders()
    }

    func deleteAllData(context: ModelContext) {
        try? context.delete(model: DailyLog.self)
        try? context.delete(model: StressEntry.self)
        try? context.delete(model: MoodEntry.self)
        try? context.delete(model: SleepEntry.self)
        try? context.delete(model: ActivityEntry.self)
        try? context.save()
    }
}

private extension Date {
    static func from(hour: Int, minute: Int) -> Date {
        var comps = Calendar.current.dateComponents([.year, .month, .day], from: .now)
        comps.hour = hour
        comps.minute = minute
        return Calendar.current.date(from: comps) ?? .now
    }
}
