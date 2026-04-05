//
//  GlassStyles.swift
//  FreakOut
//

import SwiftUI

struct RetroGlassModifier: ViewModifier {
    var cornerRadius: CGFloat = 16
    var borderWidth: CGFloat = 2

    func body(content: Content) -> some View {
        content
            .glassEffect(.regular.interactive(), in: .rect(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(RetroColors.pixelBorder, lineWidth: borderWidth)
            )
    }
}

struct PixelBorderModifier: ViewModifier {
    var cornerRadius: CGFloat = 12
    var color: Color = RetroColors.pixelBorder
    var lineWidth: CGFloat = 2

    func body(content: Content) -> some View {
        content
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(color, lineWidth: lineWidth)
            )
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}

struct NeonGlowModifier: ViewModifier {
    var color: Color
    var radius: CGFloat = 8

    func body(content: Content) -> some View {
        content
            .shadow(color: color.opacity(0.6), radius: radius)
            .shadow(color: color.opacity(0.3), radius: radius * 2)
    }
}

extension View {
    func retroGlass(cornerRadius: CGFloat = 16, borderWidth: CGFloat = 2) -> some View {
        modifier(RetroGlassModifier(cornerRadius: cornerRadius, borderWidth: borderWidth))
    }

    func pixelBorder(cornerRadius: CGFloat = 12, color: Color = RetroColors.pixelBorder, lineWidth: CGFloat = 2) -> some View {
        modifier(PixelBorderModifier(cornerRadius: cornerRadius, color: color, lineWidth: lineWidth))
    }

    func neonGlow(_ color: Color, radius: CGFloat = 8) -> some View {
        modifier(NeonGlowModifier(color: color, radius: radius))
    }
}
