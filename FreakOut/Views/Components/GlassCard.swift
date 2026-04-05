//
//  GlassCard.swift
//  FreakOut
//

import SwiftUI

struct GlassCard<Content: View>: View {
    var padding: CGFloat = 16
    var cornerRadius: CGFloat = 16
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .retroGlass(cornerRadius: cornerRadius)
    }
}

#Preview {
    GlassCard {
        VStack {
            PixelText(text: "STRESS", size: 10)
            Text("Level 3")
                .font(RetroFonts.bodyMono)
        }
    }
    .padding()
}
