//
//  MoodTimelineProvider.swift
//  FreakOutWidget
//

import WidgetKit

struct MoodEntry: TimelineEntry {
    let date: Date
    let moodRaw: String
    let moodEmoji: String
    let stressLevel: Int
}

struct MoodTimelineProvider: TimelineProvider {
    func placeholder(in context: Context) -> MoodEntry {
        MoodEntry(date: .now, moodRaw: "calm", moodEmoji: "😌", stressLevel: 3)
    }

    func getSnapshot(in context: Context, completion: @escaping (MoodEntry) -> Void) {
        let snapshot = WidgetSnapshot.load()
        completion(MoodEntry(date: snapshot.date, moodRaw: snapshot.moodRaw, moodEmoji: snapshot.moodEmoji, stressLevel: snapshot.stressLevel))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<MoodEntry>) -> Void) {
        let snapshot = WidgetSnapshot.load()
        let entry = MoodEntry(date: .now, moodRaw: snapshot.moodRaw, moodEmoji: snapshot.moodEmoji, stressLevel: snapshot.stressLevel)
        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 30, to: .now)!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }
}
