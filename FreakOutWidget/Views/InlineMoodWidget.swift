//
//  InlineMoodWidget.swift
//  FreakOutWidget
//

import WidgetKit
import SwiftUI

struct InlineMoodWidget: Widget {
    let kind = "InlineMoodWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: MoodTimelineProvider()) { entry in
            InlineMoodView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Mood Text")
        .description("Your current mood displayed inline.")
        .supportedFamilies([.accessoryInline])
    }
}

struct InlineMoodView: View {
    var entry: MoodEntry

    var body: some View {
        HStack(spacing: 4) {
            Text(entry.moodEmoji)
            Text(entry.moodRaw.capitalized)
                .font(.system(.body, design: .monospaced))
            Text("| Stress: \(entry.stressLevel)")
                .font(.system(.body, design: .monospaced))
        }
    }
}

#Preview(as: .accessoryInline) {
    InlineMoodWidget()
} timeline: {
    MoodEntry(date: .now, moodRaw: "calm", moodEmoji: "😌", stressLevel: 2)
}
