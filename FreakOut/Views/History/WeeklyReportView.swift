//
//  WeeklyReportView.swift
//  FreakOut
//

import SwiftUI

struct WeeklyReportView: View {
    var viewModel: HistoryViewModel
    @Environment(\.retroTheme) private var theme

    var body: some View {
        VStack(spacing: 16) {
            // Stats cards
            HStack(spacing: 12) {
                statCard(title: "AVG STRESS", value: String(format: "%.1f", viewModel.averageStress), color: RetroColors.stressColor(level: Int(viewModel.averageStress)))
                statCard(title: "AVG SLEEP", value: String(format: "%.1f", viewModel.averageSleep) + "h", color: RetroColors.nesCyan)
            }
            .padding(.horizontal)

            // Top triggers
            GlassCard {
                VStack(alignment: .leading, spacing: 12) {
                    PixelText(text: "TOP TRIGGERS", size: 10, color: theme.textSecondary)

                    if viewModel.topTriggers.isEmpty {
                        Text("No triggers recorded yet")
                            .font(RetroFonts.captionMono)
                            .foregroundStyle(theme.textSecondary)
                    } else {
                        ForEach(viewModel.topTriggers, id: \.trigger) { item in
                            HStack {
                                PixelIcon(type: item.trigger.pixelIconType, size: 12, color: RetroColors.nesYellow)
                                Text(item.trigger.label)
                                    .font(RetroFonts.captionMono)
                                Spacer()
                                PixelText(text: "\(item.count)x", size: 8, color: theme.textSecondary)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal)

            // Mood distribution
            GlassCard {
                VStack(alignment: .leading, spacing: 12) {
                    PixelText(text: "MOOD BREAKDOWN", size: 10, color: theme.textSecondary)

                    if viewModel.moodDistribution.isEmpty {
                        Text("No moods recorded yet")
                            .font(RetroFonts.captionMono)
                            .foregroundStyle(theme.textSecondary)
                    } else {
                        let total = viewModel.moodDistribution.reduce(0) { $0 + $1.count }
                        ForEach(viewModel.moodDistribution, id: \.mood) { item in
                            HStack(spacing: 8) {
                                PixelIcon(type: item.mood.pixelIconType, size: 16, color: item.mood.color)
                                Text(item.mood.label)
                                    .font(RetroFonts.captionMono)
                                    .frame(width: 70, alignment: .leading)

                                GeometryReader { geo in
                                    let width = geo.size.width * CGFloat(item.count) / CGFloat(max(total, 1))
                                    RoundedRectangle(cornerRadius: 2)
                                        .fill(item.mood.color)
                                        .frame(width: max(width, 4), height: 16)
                                }
                                .frame(height: 16)

                                Text("\(item.count)")
                                    .font(RetroFonts.smallMono)
                                    .foregroundStyle(theme.textSecondary)
                                    .frame(width: 24, alignment: .trailing)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical)
    }

    private func statCard(title: String, value: String, color: Color) -> some View {
        GlassCard {
            VStack(spacing: 4) {
                PixelText(text: title, size: 6, color: theme.textSecondary)
                PixelText(text: value, size: 18, color: color)
            }
            .frame(maxWidth: .infinity)
        }
    }
}
