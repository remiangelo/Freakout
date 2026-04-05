//
//  QuickLogCard.swift
//  FreakOut
//

import SwiftUI
import SwiftData

struct QuickLogCard: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.retroTheme) private var theme
    @State private var showQuickMood = false

    var body: some View {
        GlassCard {
            VStack(spacing: 12) {
                PixelText(text: "QUICK LOG", size: 8, color: theme.textSecondary)

                HStack(spacing: 12) {
                    ForEach([MoodType.happy, .calm, .neutral, .stressed, .sad], id: \.self) { mood in
                        Button {
                            quickLogMood(mood)
                        } label: {
                            PixelIcon(type: mood.pixelIconType, size: 28, color: theme.moodColor(mood))
                                .padding(8)
                                .background(
                                    Circle()
                                        .fill(theme.moodColor(mood).opacity(0.15))
                                )
                        }
                        .buttonStyle(RetroButtonStyle())
                    }
                }
            }
        }
        .padding(.horizontal)
    }

    private func quickLogMood(_ mood: MoodType) {
        let startOfDay = Calendar.current.startOfDay(for: .now)
        let endOfDay = Calendar.current.date(byAdding: .day, value: 1, to: startOfDay)!

        let descriptor = FetchDescriptor<DailyLog>(
            predicate: #Predicate { $0.date >= startOfDay && $0.date < endOfDay }
        )
        let log = (try? modelContext.fetch(descriptor))?.first ?? {
            let newLog = DailyLog(date: .now)
            modelContext.insert(newLog)
            return newLog
        }()

        let entry = MoodEntry(mood: mood)
        entry.dailyLog = log
        modelContext.insert(entry)
        try? modelContext.save()

        let impact = UIImpactFeedbackGenerator(style: .medium)
        impact.impactOccurred()
    }
}

#Preview {
    QuickLogCard()
        .modelContainer(for: DailyLog.self, inMemory: true)
        .padding()
}
