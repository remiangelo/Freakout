//
//  SleepLogStep.swift
//  FreakOut
//

import SwiftUI

struct SleepLogStep: View {
    @Bindable var viewModel: LogEntryViewModel
    @Environment(\.retroTheme) private var theme

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                PixelText(text: "SLEEP", size: 14)

                // Duration display
                GlassCard {
                    VStack(spacing: 4) {
                        PixelText(text: String(format: "%.1f", viewModel.sleepDuration), size: 24, color: RetroColors.nesCyan)
                        PixelText(text: "HOURS", size: 8, color: theme.textSecondary)
                    }
                }
                .padding(.horizontal)

                VStack(spacing: 16) {
                    // Bedtime
                    HStack {
                        PixelText(text: "BEDTIME", size: 8, color: theme.textSecondary)
                        Spacer()
                        DatePicker("", selection: $viewModel.bedtime, displayedComponents: .hourAndMinute)
                            .labelsHidden()
                    }
                    .padding(.horizontal)

                    // Wake time
                    HStack {
                        PixelText(text: "WAKE UP", size: 8, color: theme.textSecondary)
                        Spacer()
                        DatePicker("", selection: $viewModel.wakeTime, displayedComponents: .hourAndMinute)
                            .labelsHidden()
                    }
                    .padding(.horizontal)
                }

                RetroSlider(
                    value: $viewModel.sleepQuality,
                    activeColor: RetroColors.nesCyan,
                    label: "SLEEP QUALITY"
                )
                .padding(.horizontal)

                // HealthKit toggle
                GlassCard(padding: 12) {
                    Toggle(isOn: $viewModel.importFromHealthKit) {
                        HStack(spacing: 8) {
                            Image(systemName: "heart.fill")
                                .foregroundStyle(RetroColors.nesRed)
                            Text("Import from Health")
                                .font(RetroFonts.captionMono)
                        }
                    }
                    .tint(theme.accentColor)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
}
