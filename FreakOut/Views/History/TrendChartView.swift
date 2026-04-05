//
//  TrendChartView.swift
//  FreakOut
//

import SwiftUI
import Charts

struct TrendChartView: View {
    var viewModel: HistoryViewModel
    @Environment(\.retroTheme) private var theme

    var body: some View {
        VStack(spacing: 20) {
            // Stress chart
            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    PixelText(text: "STRESS", size: 10, color: theme.textSecondary)

                    if viewModel.stressData.isEmpty {
                        emptyState
                    } else {
                        Chart(viewModel.stressData, id: \.date) { item in
                            LineMark(
                                x: .value("Date", item.date),
                                y: .value("Level", item.value)
                            )
                            .foregroundStyle(RetroColors.nesRed)
                            .lineStyle(StrokeStyle(lineWidth: 2))

                            AreaMark(
                                x: .value("Date", item.date),
                                y: .value("Level", item.value)
                            )
                            .foregroundStyle(RetroColors.nesRed.opacity(0.1))
                        }
                        .chartYScale(domain: 0...10)
                        .chartYAxis {
                            AxisMarks(values: [0, 5, 10]) { value in
                                AxisValueLabel {
                                    Text("\(value.as(Int.self) ?? 0)")
                                        .font(RetroFonts.smallMono)
                                }
                                AxisGridLine()
                            }
                        }
                        .frame(height: 150)
                    }
                }
            }
            .padding(.horizontal)

            // Sleep chart
            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    PixelText(text: "SLEEP", size: 10, color: theme.textSecondary)

                    if viewModel.sleepData.isEmpty {
                        emptyState
                    } else {
                        Chart(viewModel.sleepData, id: \.date) { item in
                            BarMark(
                                x: .value("Date", item.date),
                                y: .value("Hours", item.hours)
                            )
                            .foregroundStyle(RetroColors.nesCyan)
                            .cornerRadius(2)
                        }
                        .chartYScale(domain: 0...12)
                        .frame(height: 150)
                    }
                }
            }
            .padding(.horizontal)

            // Mood timeline
            GlassCard {
                VStack(alignment: .leading, spacing: 8) {
                    PixelText(text: "MOOD", size: 10, color: theme.textSecondary)

                    if viewModel.moodData.isEmpty {
                        emptyState
                    } else {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(viewModel.moodData, id: \.date) { item in
                                    VStack(spacing: 4) {
                                        PixelIcon(type: item.mood.pixelIconType, size: 24, color: theme.moodColor(item.mood))
                                        Text(item.date, format: .dateTime.month(.abbreviated).day())
                                            .font(RetroFonts.smallMono)
                                            .foregroundStyle(theme.textSecondary)
                                    }
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical)
    }

    private var emptyState: some View {
        VStack(spacing: 8) {
            PixelIcon(type: .chart, size: 28, color: theme.textSecondary)
            Text("No data yet")
                .font(RetroFonts.captionMono)
                .foregroundStyle(theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 100)
    }
}
