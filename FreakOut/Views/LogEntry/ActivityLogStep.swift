//
//  ActivityLogStep.swift
//  FreakOut
//

import SwiftUI

struct ActivityLogStep: View {
    @Bindable var viewModel: LogEntryViewModel
    @Environment(\.retroTheme) private var theme

    private let exerciseTypes = ["Walking", "Running", "Cycling", "Yoga", "Gym", "Swimming", "Other"]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                PixelText(text: "ACTIVITY", size: 14)

                // Exercise type
                VStack(alignment: .leading, spacing: 8) {
                    PixelText(text: "EXERCISE", size: 8, color: theme.textSecondary)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(exerciseTypes, id: \.self) { type in
                                Button {
                                    viewModel.exerciseType = type
                                } label: {
                                    Text(type)
                                        .font(RetroFonts.captionMono)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(
                                            viewModel.exerciseType == type
                                                ? theme.accentColor.opacity(0.2)
                                                : Color.clear
                                        )
                                        .foregroundStyle(
                                            viewModel.exerciseType == type
                                                ? theme.accentColor
                                                : theme.textSecondary
                                        )
                                        .overlay(
                                            Capsule()
                                                .strokeBorder(
                                                    viewModel.exerciseType == type
                                                        ? theme.accentColor
                                                        : RetroColors.pixelBorder,
                                                    lineWidth: 1
                                                )
                                        )
                                        .clipShape(Capsule())
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding(.horizontal)

                // Duration
                GlassCard(padding: 12) {
                    HStack {
                        PixelText(text: "MINUTES", size: 8, color: theme.textSecondary)
                        Spacer()
                        HStack(spacing: 12) {
                            Button { viewModel.exerciseMinutes = max(0, viewModel.exerciseMinutes - 5) } label: {
                                Image(systemName: "minus.circle.fill")
                                    .font(.title2)
                                    .foregroundStyle(theme.textSecondary)
                            }
                            PixelText(text: "\(viewModel.exerciseMinutes)", size: 16)
                            Button { viewModel.exerciseMinutes += 5 } label: {
                                Image(systemName: "plus.circle.fill")
                                    .font(.title2)
                                    .foregroundStyle(theme.accentColor)
                            }
                        }
                    }
                }
                .padding(.horizontal)

                // Steps
                GlassCard(padding: 12) {
                    HStack {
                        PixelText(text: "STEPS", size: 8, color: theme.textSecondary)
                        Spacer()
                        TextField("0", value: $viewModel.steps, format: .number)
                            .font(RetroFonts.pixelHeadline)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 100)
                    }
                }
                .padding(.horizontal)

                // Water
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        PixelText(text: "WATER", size: 8, color: theme.textSecondary)
                        Spacer()
                        PixelText(text: "\(viewModel.waterGlasses)/8", size: 10, color: RetroColors.nesCyan)
                    }
                    .padding(.horizontal)

                    HStack(spacing: 6) {
                        ForEach(0..<8, id: \.self) { i in
                            Button {
                                viewModel.waterGlasses = i < viewModel.waterGlasses ? i : i + 1
                            } label: {
                                Image(systemName: i < viewModel.waterGlasses ? "drop.fill" : "drop")
                                    .font(.system(size: 20))
                                    .foregroundStyle(i < viewModel.waterGlasses ? RetroColors.nesCyan : RetroColors.pixelBorder)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
    }
}
