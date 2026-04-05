//
//  RetroSlider.swift
//  FreakOut
//

import SwiftUI

struct RetroSlider: View {
    @Binding var value: Int
    var range: ClosedRange<Int> = 1...10
    var activeColor: Color = RetroColors.nesGreen
    var label: String = ""
    var showValue: Bool = true

    @Environment(\.retroTheme) private var theme

    private var blockCount: Int { range.upperBound - range.lowerBound + 1 }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if !label.isEmpty {
                HStack {
                    PixelText(text: label, size: 8, color: theme.textSecondary)
                    Spacer()
                    if showValue {
                        PixelText(text: "\(value)", size: 12, color: colorForValue)
                    }
                }
            }

            GeometryReader { geo in
                let blockWidth = (geo.size.width - CGFloat(blockCount - 1) * 3) / CGFloat(blockCount)
                HStack(spacing: 3) {
                    ForEach(range, id: \.self) { i in
                        RoundedRectangle(cornerRadius: 2)
                            .fill(i <= value ? colorForBlock(i) : theme.surfaceColor.opacity(0.3))
                            .frame(width: max(blockWidth, 4), height: 28)
                            .overlay(
                                RoundedRectangle(cornerRadius: 2)
                                    .strokeBorder(RetroColors.pixelBorder, lineWidth: 1)
                            )
                    }
                }
                .contentShape(Rectangle())
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { gesture in
                            let fraction = gesture.location.x / geo.size.width
                            let newValue = range.lowerBound + Int(fraction * CGFloat(blockCount))
                            let clamped = min(range.upperBound, max(range.lowerBound, newValue))
                            if clamped != value {
                                value = clamped
                                let impact = UIImpactFeedbackGenerator(style: .light)
                                impact.impactOccurred()
                            }
                        }
                )
            }
            .frame(height: 28)
        }
    }

    private var colorForValue: Color {
        colorForBlock(value)
    }

    private func colorForBlock(_ i: Int) -> Color {
        let fraction = Double(i - range.lowerBound) / Double(blockCount - 1)
        if fraction < 0.3 {
            return RetroColors.nesGreen
        } else if fraction < 0.6 {
            return RetroColors.nesYellow
        } else {
            return RetroColors.nesRed
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State var value = 5
        var body: some View {
            RetroSlider(value: $value, label: "STRESS")
                .padding()
        }
    }
    return PreviewWrapper()
}
