//
//  NotesLogStep.swift
//  FreakOut
//

import SwiftUI

struct NotesLogStep: View {
    @Bindable var viewModel: LogEntryViewModel
    @Environment(\.retroTheme) private var theme

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                PixelText(text: "NOTES", size: 14)

                // Text editor
                GlassCard {
                    TextEditor(text: $viewModel.notes)
                        .font(RetroFonts.bodyMono)
                        .frame(minHeight: 120)
                        .scrollContentBackground(.hidden)
                }
                .padding(.horizontal)

                // Summary
                GlassCard {
                    VStack(alignment: .leading, spacing: 12) {
                        PixelText(text: "SUMMARY", size: 10, color: theme.textSecondary)

                        summaryRow(label: "Stress", value: "\(viewModel.stressLevel)/10", color: RetroColors.stressColor(level: viewModel.stressLevel))
                        moodSummaryRow
                        summaryRow(label: "Energy", value: "\(viewModel.energyLevel)/10", color: RetroColors.nesOrange)
                        summaryRow(label: "Sleep", value: String(format: "%.1fh (Q:%d)", viewModel.sleepDuration, viewModel.sleepQuality), color: RetroColors.nesCyan)
                        summaryRow(label: "Water", value: "\(viewModel.waterGlasses) glasses", color: RetroColors.nesBlue)

                        if !viewModel.selectedTriggers.isEmpty {
                            summaryRow(label: "Triggers", value: viewModel.selectedTriggers.map(\.label).joined(separator: ", "), color: RetroColors.nesYellow)
                        }
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }

    private var moodSummaryRow: some View {
        HStack {
            Text("Mood")
                .font(RetroFonts.captionMono)
                .foregroundStyle(theme.textSecondary)
            Spacer()
            HStack(spacing: 4) {
                PixelIcon(type: viewModel.selectedMood.pixelIconType, size: 12, color: viewModel.selectedMood.color)
                Text(viewModel.selectedMood.label)
                    .font(RetroFonts.captionMono)
                    .foregroundStyle(viewModel.selectedMood.color)
            }
        }
    }

    private func summaryRow(label: String, value: String, color: Color) -> some View {
        HStack {
            Text(label)
                .font(RetroFonts.captionMono)
                .foregroundStyle(theme.textSecondary)
            Spacer()
            Text(value)
                .font(RetroFonts.captionMono)
                .foregroundStyle(color)
        }
    }
}
