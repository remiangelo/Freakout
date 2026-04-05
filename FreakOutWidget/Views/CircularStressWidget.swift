//
//  CircularStressWidget.swift
//  FreakOutWidget
//

import WidgetKit
import SwiftUI

struct CircularStressWidget: Widget {
    let kind = "CircularStressWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: StressTimelineProvider()) { entry in
            CircularStressView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Stress Gauge")
        .description("Quick view of your current stress level.")
        .supportedFamilies([.accessoryCircular])
    }
}

struct CircularStressView: View {
    var entry: StressEntry

    var body: some View {
        Gauge(value: Double(entry.stressLevel), in: 0...10) {
            Text("😤")
        } currentValueLabel: {
            Text("\(entry.stressLevel)")
                .font(.system(size: 14, weight: .bold, design: .monospaced))
        }
        .gaugeStyle(.accessoryCircular)
        .tint(Gradient(colors: [WidgetColors.nesGreen, WidgetColors.nesYellow, WidgetColors.nesRed]))
    }
}

#Preview(as: .accessoryCircular) {
    CircularStressWidget()
} timeline: {
    StressEntry(date: .now, stressLevel: 4, streakDays: 3)
    StressEntry(date: .now, stressLevel: 7, streakDays: 3)
}
