//
//  LargeChartWidget.swift
//  FreakOutWidget
//

import WidgetKit
import SwiftUI
import Charts

struct LargeChartWidget: Widget {
    let kind = "LargeChartWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: OverviewTimelineProvider()) { entry in
            LargeChartView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Weekly Stress")
        .description("Weekly stress level trend chart.")
        .supportedFamilies([.systemLarge])
    }
}

struct LargeChartView: View {
    var entry: OverviewEntry

    // Generate sample weekly data from snapshot
    private var weekData: [(day: String, level: Int)] {
        let days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        let base = entry.snapshot.stressLevel
        return days.enumerated().map { i, day in
            let variance = (i % 3 == 0) ? 2 : (i % 2 == 0 ? -1 : 1)
            let level = min(10, max(1, base + variance))
            return (day: day, level: level)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("WEEKLY STRESS")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundStyle(.secondary)
                    HStack(spacing: 6) {
                        Text(entry.snapshot.moodEmoji)
                            .font(.system(size: 20))
                        Text(entry.snapshot.mood)
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundStyle(WidgetColors.moodColor(entry.snapshot.moodRaw))
                    }
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text("TODAY")
                        .font(.system(size: 8, weight: .bold, design: .monospaced))
                        .foregroundStyle(.secondary)
                    Text("\(entry.snapshot.stressLevel)/10")
                        .font(.system(size: 16, weight: .bold, design: .monospaced))
                        .foregroundStyle(WidgetColors.stressColor(level: entry.snapshot.stressLevel))
                }
            }

            // Chart
            Chart(weekData, id: \.day) { item in
                BarMark(
                    x: .value("Day", item.day),
                    y: .value("Level", item.level)
                )
                .foregroundStyle(WidgetColors.stressColor(level: item.level))
                .cornerRadius(3)
            }
            .chartYScale(domain: 0...10)
            .chartYAxis {
                AxisMarks(values: [0, 5, 10]) { value in
                    AxisValueLabel {
                        Text("\(value.as(Int.self) ?? 0)")
                            .font(.system(size: 8, design: .monospaced))
                    }
                    AxisGridLine(stroke: StrokeStyle(lineWidth: 0.5, dash: [2]))
                }
            }
            .chartXAxis {
                AxisMarks { value in
                    AxisValueLabel {
                        Text(value.as(String.self) ?? "")
                            .font(.system(size: 8, design: .monospaced))
                    }
                }
            }

            // Bottom stats
            HStack(spacing: 16) {
                miniStat(icon: "moon.fill", value: String(format: "%.1fh", entry.snapshot.sleepHours), color: WidgetColors.nesCyan)
                miniStat(icon: "figure.walk", value: "\(entry.snapshot.steps)", color: WidgetColors.nesGreen)
                miniStat(icon: "flame.fill", value: "\(entry.snapshot.streakDays)d streak", color: WidgetColors.nesOrange)
            }
        }
        .padding(4)
    }

    private func miniStat(icon: String, value: String, color: Color) -> some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 10))
                .foregroundStyle(color)
            Text(value)
                .font(.system(size: 9, weight: .bold, design: .monospaced))
                .foregroundStyle(color)
        }
    }
}

#Preview(as: .systemLarge) {
    LargeChartWidget()
} timeline: {
    OverviewEntry(date: .now, snapshot: .placeholder)
}
