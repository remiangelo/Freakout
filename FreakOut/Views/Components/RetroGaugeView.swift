//
//  RetroGaugeView.swift
//  FreakOut
//

import SwiftUI

struct RetroGaugeView: View {
    var value: Int // 1-10
    var maxValue: Int = 10
    var size: CGFloat = 120
    var label: String = "STRESS"

    @Environment(\.retroTheme) private var theme

    private var fraction: Double {
        Double(value) / Double(maxValue)
    }

    private var gaugeColor: Color {
        theme.stressColor(level: value)
    }

    var body: some View {
        ZStack {
            // Background track
            Circle()
                .trim(from: 0.15, to: 0.85)
                .stroke(RetroColors.pixelBorder.opacity(0.3), style: StrokeStyle(lineWidth: 12, lineCap: .round))
                .rotationEffect(.degrees(90))

            // Segments
            ForEach(0..<maxValue, id: \.self) { i in
                let segStart = 0.15 + (0.7 * Double(i) / Double(maxValue))
                let segEnd = 0.15 + (0.7 * Double(i + 1) / Double(maxValue)) - 0.005
                Circle()
                    .trim(from: segStart, to: segEnd)
                    .stroke(
                        i < value ? gaugeColor : RetroColors.pixelBorder.opacity(0.15),
                        style: StrokeStyle(lineWidth: 12, lineCap: .butt)
                    )
                    .rotationEffect(.degrees(90))
            }

            // Center text
            VStack(spacing: 2) {
                Text("\(value)")
                    .font(RetroFonts.pixelScore)
                    .foregroundStyle(gaugeColor)
                Text(label)
                    .font(RetroFonts.pixelCaption)
                    .foregroundStyle(theme.textSecondary)
            }
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    HStack {
        RetroGaugeView(value: 3, label: "STRESS")
        RetroGaugeView(value: 7, label: "STRESS")
    }
    .padding()
}
