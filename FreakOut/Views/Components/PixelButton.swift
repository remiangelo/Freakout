//
//  PixelButton.swift
//  FreakOut
//

import SwiftUI

struct PixelButton: View {
    let title: String
    var icon: String? = nil
    var color: Color = RetroColors.nesGreen
    var isSmall: Bool = false
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: {
            let impact = UIImpactFeedbackGenerator(style: .medium)
            impact.impactOccurred()
            action()
        }) {
            HStack(spacing: 6) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: isSmall ? 12 : 16, weight: .bold))
                }
                Text(title)
                    .font(isSmall ? RetroFonts.pixelCaption : RetroFonts.pixelHeadline)
            }
            .foregroundStyle(.white)
            .padding(.horizontal, isSmall ? 12 : 20)
            .padding(.vertical, isSmall ? 8 : 12)
            .background(color)
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .strokeBorder(color.opacity(0.5), lineWidth: 2)
            )
            .glassEffect(.regular.interactive(), in: .capsule)
        }
        .buttonStyle(RetroButtonStyle())
    }
}

struct RetroButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1.0)
            .opacity(configuration.isPressed ? 0.85 : 1.0)
            .animation(.spring(duration: 0.2), value: configuration.isPressed)
    }
}

#Preview {
    VStack(spacing: 16) {
        PixelButton(title: "LOG MOOD", icon: "plus") {}
        PixelButton(title: "SKIP", isSmall: true) {}
    }
    .padding()
}
