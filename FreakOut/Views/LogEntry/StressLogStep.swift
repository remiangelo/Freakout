//
//  StressLogStep.swift
//  FreakOut
//

import SwiftUI

struct StressLogStep: View {
    @Bindable var viewModel: LogEntryViewModel
    @Environment(\.retroTheme) private var theme

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                PixelText(text: "STRESS LEVEL", size: 14)

                RetroSlider(value: $viewModel.stressLevel, label: "HOW STRESSED?")
                    .padding(.horizontal)

                // Triggers
                VStack(alignment: .leading, spacing: 12) {
                    PixelText(text: "TRIGGERS", size: 10, color: theme.textSecondary)

                    FlowLayout(spacing: 8) {
                        ForEach(StressTrigger.allCases) { trigger in
                            pixelChipButton(
                                label: trigger.label,
                                pixelIcon: trigger.pixelIconType,
                                isSelected: viewModel.selectedTriggers.contains(trigger)
                            ) {
                                if viewModel.selectedTriggers.contains(trigger) {
                                    viewModel.selectedTriggers.remove(trigger)
                                } else {
                                    viewModel.selectedTriggers.insert(trigger)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)

                // Symptoms
                VStack(alignment: .leading, spacing: 12) {
                    PixelText(text: "SYMPTOMS", size: 10, color: theme.textSecondary)

                    FlowLayout(spacing: 8) {
                        ForEach(SymptomType.allCases) { symptom in
                            pixelChipButton(
                                label: symptom.label,
                                pixelIcon: symptom.pixelIconType,
                                isSelected: viewModel.selectedSymptoms.contains(symptom)
                            ) {
                                if viewModel.selectedSymptoms.contains(symptom) {
                                    viewModel.selectedSymptoms.remove(symptom)
                                } else {
                                    viewModel.selectedSymptoms.insert(symptom)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }

    private func pixelChipButton(label: String, pixelIcon: PixelIconType, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 4) {
                PixelIcon(type: pixelIcon, size: 10, color: isSelected ? theme.accentColor : theme.textSecondary)
                Text(label)
                    .font(RetroFonts.smallMono)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(isSelected ? theme.accentColor.opacity(0.2) : Color.clear)
            .overlay(
                Capsule()
                    .strokeBorder(isSelected ? theme.accentColor : RetroColors.pixelBorder, lineWidth: isSelected ? 2 : 1)
            )
            .clipShape(Capsule())
            .foregroundStyle(isSelected ? theme.accentColor : theme.textSecondary)
        }
        .buttonStyle(.plain)
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = layout(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = layout(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y), proposal: .unspecified)
        }
    }

    private func layout(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth && x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }

        return (CGSize(width: maxWidth, height: y + rowHeight), positions)
    }
}
