//
//  DashboardView.swift
//  FreakOut
//

import SwiftUI
import SwiftData

struct DashboardView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.retroTheme) private var theme
    @State private var viewModel = DashboardViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Greeting
                    HStack {
                        PixelText(text: viewModel.greeting, size: 14)
                        Spacer()
                        streakBadge
                    }
                    .padding(.horizontal)

                    // Mascot + Mood Ring
                    HStack(spacing: 24) {
                        MascotView(mood: viewModel.todayMood, size: 80)
                        MoodRingView(mood: viewModel.todayMood, size: 100)
                    }
                    .padding(.vertical, 8)

                    // Quick Log
                    QuickLogCard()

                    // Summary Grid
                    LazyVGrid(columns: [
                        GridItem(.flexible(), spacing: 12),
                        GridItem(.flexible(), spacing: 12)
                    ], spacing: 12) {
                        DailySummaryCard(
                            title: "STRESS",
                            value: "\(viewModel.todayStress)",
                            subtitle: "avg level",
                            icon: "flame.fill",
                            color: RetroColors.stressColor(level: viewModel.todayStress),
                            pixelIconType: .flame
                        )
                        DailySummaryCard(
                            title: "MOOD",
                            value: viewModel.todayMood.label,
                            subtitle: viewModel.todayMood.label,
                            icon: "face.smiling.fill",
                            color: viewModel.todayMood.color,
                            pixelIconType: viewModel.todayMood.pixelIconType
                        )
                        DailySummaryCard(
                            title: "SLEEP",
                            value: String(format: "%.1f", viewModel.todaySleepHours),
                            subtitle: "hours",
                            icon: "moon.fill",
                            color: RetroColors.sleepGood,
                            pixelIconType: .moon
                        )
                        DailySummaryCard(
                            title: "STEPS",
                            value: formatSteps(viewModel.todaySteps),
                            subtitle: "walked",
                            icon: "figure.walk",
                            color: RetroColors.nesGreen,
                            pixelIconType: .walk
                        )
                    }
                    .padding(.horizontal)

                    // Stress Gauge
                    GlassCard {
                        VStack(spacing: 8) {
                            PixelText(text: "TODAY'S STRESS", size: 8, color: theme.textSecondary)
                            RetroGaugeView(value: max(1, viewModel.todayStress), size: 140)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .refreshable {
                await viewModel.refresh(context: modelContext)
            }
            .task {
                await viewModel.load(context: modelContext)
            }
        }
        .background(theme.backgroundColor.ignoresSafeArea())
    }

    private var streakBadge: some View {
        HStack(spacing: 4) {
            PixelIcon(type: .flame, size: 16, color: RetroColors.nesOrange)
            PixelText(text: "\(viewModel.streakDays)", size: 12, color: RetroColors.nesOrange)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .retroGlass(cornerRadius: 12)
    }

    private func formatSteps(_ steps: Int) -> String {
        if steps >= 1000 {
            return String(format: "%.1fK", Double(steps) / 1000.0)
        }
        return "\(steps)"
    }
}

#Preview {
    DashboardView()
        .modelContainer(for: DailyLog.self, inMemory: true)
}
