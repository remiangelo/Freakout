//
//  HistoryView.swift
//  FreakOut
//

import SwiftUI
import SwiftData

struct HistoryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.retroTheme) private var theme
    @State private var viewModel = HistoryViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // Time range picker
                HStack(spacing: 8) {
                    ForEach(HistoryViewModel.TimeRange.allCases, id: \.self) { range in
                        Button {
                            viewModel.timeRange = range
                            viewModel.load(context: modelContext)
                        } label: {
                            PixelText(
                                text: range.rawValue,
                                size: 10,
                                color: viewModel.timeRange == range ? .white : theme.textSecondary
                            )
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(viewModel.timeRange == range ? theme.accentColor : Color.clear)
                            .clipShape(Capsule())
                            .overlay(
                                Capsule()
                                    .strokeBorder(viewModel.timeRange == range ? theme.accentColor : RetroColors.pixelBorder, lineWidth: 1)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)

                // Chart type tabs
                HStack(spacing: 8) {
                    ForEach(HistoryViewModel.ChartType.allCases, id: \.self) { type in
                        Button {
                            viewModel.chartType = type
                        } label: {
                            Text(type.rawValue)
                                .font(RetroFonts.captionMono)
                                .foregroundStyle(viewModel.chartType == type ? theme.accentColor : theme.textSecondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                        }
                        .buttonStyle(.plain)
                    }
                }

                // Content
                ScrollView {
                    switch viewModel.chartType {
                    case .trend:
                        TrendChartView(viewModel: viewModel)
                    case .heatmap:
                        CalendarHeatmapView(viewModel: viewModel)
                    case .report:
                        WeeklyReportView(viewModel: viewModel)
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    PixelText(text: "HISTORY", size: 12)
                }
            }
            .task {
                viewModel.load(context: modelContext)
            }
        }
        .background(theme.backgroundColor.ignoresSafeArea())
    }
}

#Preview {
    HistoryView()
        .modelContainer(for: DailyLog.self, inMemory: true)
}
