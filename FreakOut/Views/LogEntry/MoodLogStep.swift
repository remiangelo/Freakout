//
//  MoodLogStep.swift
//  FreakOut
//

import SwiftUI

struct MoodLogStep: View {
    @Bindable var viewModel: LogEntryViewModel
    @Environment(\.retroTheme) private var theme

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                PixelText(text: "HOW DO YOU FEEL?", size: 14)

                // Mascot preview
                MascotView(mood: viewModel.selectedMood, size: 64)
                    .padding(.vertical, 4)

                EmojiPicker(selectedMood: $viewModel.selectedMood)
                    .padding(.horizontal)

                Divider()

                VStack(spacing: 8) {
                    RetroSlider(
                        value: $viewModel.energyLevel,
                        activeColor: RetroColors.nesOrange,
                        label: "ENERGY LEVEL"
                    )
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
}
