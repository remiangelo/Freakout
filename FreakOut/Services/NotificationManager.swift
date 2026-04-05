//
//  NotificationManager.swift
//  FreakOut
//

import Foundation
import UserNotifications

@Observable
final class NotificationManager {
    static let shared = NotificationManager()

    var isAuthorized = false
    var morningReminderEnabled = true
    var eveningReminderEnabled = true
    var morningTime = DateComponents(hour: 9, minute: 0)
    var eveningTime = DateComponents(hour: 21, minute: 0)

    private let center = UNUserNotificationCenter.current()

    func requestAuthorization() async -> Bool {
        do {
            let granted = try await center.requestAuthorization(options: [.alert, .badge, .sound])
            isAuthorized = granted
            return granted
        } catch {
            return false
        }
    }

    func scheduleReminders() {
        center.removeAllPendingNotificationRequests()

        if morningReminderEnabled {
            scheduleMorningReminder()
        }
        if eveningReminderEnabled {
            scheduleEveningReminder()
        }
    }

    private func scheduleMorningReminder() {
        let content = UNMutableNotificationContent()
        content.title = "GOOD MORNING!"
        content.body = "Time to check in! How are you feeling today? Your pixel pal is waiting."
        content.sound = .default

        let trigger = UNCalendarNotificationTrigger(dateMatching: morningTime, repeats: true)
        let request = UNNotificationRequest(identifier: "morning-checkin", content: content, trigger: trigger)
        center.add(request)
    }

    private func scheduleEveningReminder() {
        let content = UNMutableNotificationContent()
        content.title = "EVENING CHECK-IN"
        content.body = "How was your day? Log your mood and stress before bed. Sweet dreams!"
        content.sound = .default

        let trigger = UNCalendarNotificationTrigger(dateMatching: eveningTime, repeats: true)
        let request = UNNotificationRequest(identifier: "evening-checkin", content: content, trigger: trigger)
        center.add(request)
    }

    func cancelAll() {
        center.removeAllPendingNotificationRequests()
    }
}
