//
//  MediumOverviewWidget.swift
//  FreakOutWidget
//

import WidgetKit
import SwiftUI

struct MediumOverviewWidget: Widget {
    let kind = "MediumOverviewWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: OverviewTimelineProvider()) { entry in
            MediumOverviewView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Today's Overview")
        .description("Full wellness overview for today.")
        .supportedFamilies([.systemMedium])
    }
}

struct MediumOverviewView: View {
    var entry: OverviewEntry

    var body: some View {
        HStack(spacing: 16) {
            // Mood + Stress
            VStack(spacing: 8) {
                Text(entry.snapshot.moodEmoji)
                    .font(.system(size: 32))
                Text(entry.snapshot.mood)
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .foregroundStyle(WidgetColors.moodColor(entry.snapshot.moodRaw))

                Gauge(value: Double(entry.snapshot.stressLevel), in: 0...10) {
                    EmptyView()
                } currentValueLabel: {
                    Text("\(entry.snapshot.stressLevel)")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                }
                .gaugeStyle(.accessoryLinear)
                .tint(Gradient(colors: [WidgetColors.nesGreen, WidgetColors.nesYellow, WidgetColors.nesRed]))
            }
            .frame(maxWidth: .infinity)

            Divider()

            // Stats
            VStack(alignment: .leading, spacing: 6) {
                statRow(icon: "moon.fill", label: "Sleep", value: String(format: "%.1fh", entry.snapshot.sleepHours), color: WidgetColors.nesCyan)
                statRow(icon: "figure.walk", label: "Steps", value: formatSteps(entry.snapshot.steps), color: WidgetColors.nesGreen)
                statRow(icon: "flame.fill", label: "Streak", value: "\(entry.snapshot.streakDays)d", color: WidgetColors.nesOrange)
            }
            .frame(maxWidth: .infinity)
        }
        .padding(4)
    }

    private func statRow(icon: String, label: String, value: String, color: Color) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 11))
                .foregroundStyle(color)
                .frame(width: 16)
            Text(label)
                .font(.system(size: 9, design: .monospaced))
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .foregroundStyle(color)
        }
    }

    private func formatSteps(_ steps: Int) -> String {
        if steps >= 1000 { return String(format: "%.1fK", Double(steps) / 1000.0) }
        return "\(steps)"
    }
}

#Preview(as: .systemMedium) {
    MediumOverviewWidget()
} timeline: {
    OverviewEntry(date: .now, snapshot: .placeholder)
}
