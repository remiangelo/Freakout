//
//  DailySummaryCard.swift
//  FreakOut
//

import SwiftUI

struct DailySummaryCard: View {
    var title: String
    var value: String
    var subtitle: String
    var icon: String
    var color: Color
    var pixelIconType: PixelIconType? = nil

    @Environment(\.retroTheme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        GlassCard(padding: 12) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    if let pixelType = pixelIconType {
                        PixelIcon(type: pixelType, size: 14, color: color)
                    } else {
                        Image(systemName: icon)
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(color)
                    }
                    Spacer()
                    PixelText(text: title, size: 6, color: theme.textSecondary)
                }

                Text(value)
                    .font(RetroFonts.pixelTitle)
                    .foregroundStyle(color)
                    .minimumScaleFactor(0.5)

                Text(subtitle)
                    .font(RetroFonts.captionMono)
                    .foregroundStyle(theme.textSecondary)
            }
        }
        .overlay(
            Group {
                if colorScheme == .dark {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(color.opacity(0.3), lineWidth: 1)
                }
            }
        )
    }
}

#Preview {
    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
        DailySummaryCard(title: "STRESS", value: "4", subtitle: "avg level", icon: "flame.fill", color: RetroColors.nesYellow)
        DailySummaryCard(title: "MOOD", value: "Happy", subtitle: "Happy", icon: "face.smiling.fill", color: RetroColors.nesGreen, pixelIconType: .faceHappy)
    }
    .padding()
}
