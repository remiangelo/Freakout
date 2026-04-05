//
//  RectangularSummaryWidget.swift
//  FreakOutWidget
//

import WidgetKit
import SwiftUI

struct RectangularSummaryWidget: Widget {
    let kind = "RectangularSummaryWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: MoodTimelineProvider()) { entry in
            RectangularSummaryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Mood & Stress")
        .description("Your mood and stress at a glance.")
        .supportedFamilies([.accessoryRectangular, .systemSmall])
    }
}

struct RectangularSummaryView: View {
    var entry: MoodEntry
    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .accessoryRectangular:
            lockScreenView
        default:
            homeSmallView
        }
    }

    private var lockScreenView: some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 4) {
                Text(entry.moodEmoji)
                    .font(.system(size: 14))
                Text(entry.moodRaw.capitalized)
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
            }
            HStack(spacing: 4) {
                Text("Stress:")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundStyle(.secondary)
                ProgressView(value: Double(entry.stressLevel), total: 10)
                    .tint(entry.stressLevel > 6 ? .red : .green)
                Text("\(entry.stressLevel)")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
            }
        }
    }

    private var homeSmallView: some View {
        VStack(spacing: 8) {
            Text(entry.moodEmoji)
                .font(.system(size: 36))

            Text(entry.moodRaw.capitalized)
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .foregroundStyle(WidgetColors.moodColor(entry.moodRaw))

            HStack(spacing: 4) {
                Text("Stress")
                    .font(.system(size: 8, design: .monospaced))
                    .foregroundStyle(.secondary)
                Text("\(entry.stressLevel)/10")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundStyle(WidgetColors.stressColor(level: entry.stressLevel))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview(as: .accessoryRectangular) {
    RectangularSummaryWidget()
} timeline: {
    MoodEntry(date: .now, moodRaw: "happy", moodEmoji: "😊", stressLevel: 3)
}
