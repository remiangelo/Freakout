//
//  StressTimelineProvider.swift
//  FreakOutWidget
//

import WidgetKit

struct StressEntry: TimelineEntry {
    let date: Date
    let stressLevel: Int
    let streakDays: Int
}

struct StressTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> StressEntry {
        StressEntry(date: .now, stressLevel: 3, streakDays: 5)
    }

    func getSnapshot(in context: Context, completion: @escaping (StressEntry) -> Void) {
        let snapshot = WidgetSnapshot.load()
        completion(StressEntry(date: snapshot.date, stressLevel: snapshot.stressLevel, streakDays: snapshot.streakDays))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StressEntry>) -> Void) {
        let snapshot = WidgetSnapshot.load()
        let entry = StressEntry(date: .now, stressLevel: snapshot.stressLevel, streakDays: snapshot.streakDays)
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: .now)!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }
}
