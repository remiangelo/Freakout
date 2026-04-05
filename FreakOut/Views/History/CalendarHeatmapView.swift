//
//  CalendarHeatmapView.swift
//  FreakOut
//

import SwiftUI

struct CalendarHeatmapView: View {
    var viewModel: HistoryViewModel
    @Environment(\.retroTheme) private var theme
    @State private var selectedDate: Date?

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 3), count: 13)
    private let calendar = Calendar.current

    var body: some View {
        VStack(spacing: 16) {
            GlassCard {
                VStack(alignment: .leading, spacing: 12) {
                    PixelText(text: "STRESS HEATMAP", size: 10, color: theme.textSecondary)

                    // Weekday labels
                    HStack(spacing: 0) {
                        ForEach(["M", "T", "W", "T", "F", "S", "S"], id: \.self) { day in
                            Text(day)
                                .font(RetroFonts.smallMono)
                                .foregroundStyle(theme.textSecondary)
                                .frame(maxWidth: .infinity)
                        }
                    }

                    // Grid
                    let days = generateDays()
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 3), count: 7), spacing: 3) {
                        ForEach(days, id: \.self) { date in
                            let stressLevel = viewModel.heatmapData[calendar.startOfDay(for: date)]
                            RoundedRectangle(cornerRadius: 2)
                                .fill(heatmapColor(for: stressLevel))
                                .aspectRatio(1, contentMode: .fit)
                                .overlay(
                                    Group {
                                        if calendar.isDateInToday(date) {
                                            RoundedRectangle(cornerRadius: 2)
                                                .strokeBorder(theme.accentColor, lineWidth: 2)
                                        }
                                    }
                                )
                                .onTapGesture {
                                    selectedDate = date
                                }
                        }
                    }

                    // Legend
                    HStack(spacing: 4) {
                        Text("Low")
                            .font(RetroFonts.smallMono)
                            .foregroundStyle(theme.textSecondary)
                        ForEach([0.0, 2.0, 4.0, 6.0, 8.0, 10.0], id: \.self) { level in
                            RoundedRectangle(cornerRadius: 2)
                                .fill(heatmapColor(for: level))
                                .frame(width: 12, height: 12)
                        }
                        Text("High")
                            .font(RetroFonts.smallMono)
                            .foregroundStyle(theme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)

                    // Selected date info
                    if let date = selectedDate {
                        let level = viewModel.heatmapData[calendar.startOfDay(for: date)]
                        HStack {
                            Text(date, format: .dateTime.month(.abbreviated).day())
                                .font(RetroFonts.captionMono)
                            Spacer()
                            if let level {
                                PixelText(text: "Stress: \(Int(level))", size: 8, color: RetroColors.stressColor(level: Int(level)))
                            } else {
                                Text("No data")
                                    .font(RetroFonts.captionMono)
                                    .foregroundStyle(theme.textSecondary)
                            }
                        }
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical)
    }

    private func generateDays() -> [Date] {
        let end = calendar.startOfDay(for: .now)
        let daysToShow: Int
        switch viewModel.timeRange {
        case .week: daysToShow = 7
        case .month: daysToShow = 30
        case .quarter: daysToShow = 90
        }
        let start = calendar.date(byAdding: .day, value: -(daysToShow - 1), to: end)!
        var days: [Date] = []
        var current = start
        while current <= end {
            days.append(current)
            current = calendar.date(byAdding: .day, value: 1, to: current)!
        }
        return days
    }

    private func heatmapColor(for level: Double?) -> Color {
        guard let level else { return RetroColors.pixelBorder.opacity(0.1) }
        switch level {
        case 0..<2: return RetroColors.nesGreen.opacity(0.4)
        case 2..<4: return RetroColors.nesGreen
        case 4..<6: return RetroColors.nesYellow
        case 6..<8: return RetroColors.nesOrange
        case 8...10: return RetroColors.nesRed
        default: return RetroColors.pixelBorder.opacity(0.1)
        }
    }
}
