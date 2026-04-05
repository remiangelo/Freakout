//
//  MoodRingView.swift
//  FreakOut
//

import SwiftUI

struct MoodRingView: View {
    var mood: MoodType
    var size: CGFloat = 100

    @State private var rotation: Double = 0
    @State private var pulseScale: CGFloat = 1.0
    @Environment(\.retroTheme) private var theme

    var body: some View {
        ZStack {
            // Rotating gradient ring
            Circle()
                .strokeBorder(
                    AngularGradient(
                        colors: MoodType.allCases.map { theme.moodColor($0) },
                        center: .center
                    ),
                    lineWidth: 8
                )
                .frame(width: size, height: size)
                .rotationEffect(.degrees(rotation))

            // Glass center
            Circle()
                .fill(theme.moodColor(mood).opacity(0.15))
                .frame(width: size - 24, height: size - 24)
                .glassEffect(.regular, in: .circle)

            // Mood pixel icon
            PixelIcon(type: mood.pixelIconType, size: size * 0.3, color: theme.moodColor(mood))
                .scaleEffect(pulseScale)
        }
        .onAppear {
            withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
                rotation = 360
            }
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                pulseScale = 1.1
            }
        }
    }
}

#Preview {
    MoodRingView(mood: .happy)
        .padding()
}
