//
//  EmojiPicker.swift
//  FreakOut
//

import SwiftUI

struct EmojiPicker: View {
    @Binding var selectedMood: MoodType
    var onSelect: ((MoodType) -> Void)? = nil

    @Environment(\.retroTheme) private var theme

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(MoodType.allCases) { mood in
                Button {
                    withAnimation(.spring(duration: 0.3)) {
                        selectedMood = mood
                    }
                    let impact = UIImpactFeedbackGenerator(style: .medium)
                    impact.impactOccurred()
                    onSelect?(mood)
                } label: {
                    VStack(spacing: 6) {
                        PixelIcon(type: mood.pixelIconType, size: 32, color: theme.moodColor(mood))
                        Text(mood.label)
                            .font(RetroFonts.pixelCaption)
                            .foregroundStyle(theme.textSecondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(selectedMood == mood ? theme.moodColor(mood).opacity(0.2) : Color.clear)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .strokeBorder(
                                selectedMood == mood ? theme.moodColor(mood) : RetroColors.pixelBorder,
                                lineWidth: selectedMood == mood ? 3 : 1
                            )
                    )
                    .scaleEffect(selectedMood == mood ? 1.05 : 1.0)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State var mood: MoodType = .neutral
        var body: some View {
            EmojiPicker(selectedMood: $mood)
                .padding()
        }
    }
    return PreviewWrapper()
}
