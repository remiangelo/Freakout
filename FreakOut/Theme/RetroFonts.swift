//
//  RetroFonts.swift
//  FreakOut
//

import SwiftUI

struct RetroFonts {
    static let pixelFontName = "PressStart2P-Regular"

    static func pixel(size: CGFloat) -> Font {
        .custom(pixelFontName, size: size)
    }

    static func mono(size: CGFloat) -> Font {
        .system(size: size, design: .monospaced)
    }

    // Named sizes
    static var pixelTitle: Font { pixel(size: 16) }
    static var pixelHeadline: Font { pixel(size: 12) }
    static var pixelCaption: Font { pixel(size: 8) }
    static var pixelScore: Font { pixel(size: 24) }

    static var bodyMono: Font { mono(size: 14) }
    static var captionMono: Font { mono(size: 12) }
    static var smallMono: Font { mono(size: 10) }

    static func registerFonts() {
        guard let fontURL = Bundle.main.url(forResource: "PressStart2P-Regular", withExtension: "ttf") else {
            return
        }
        CTFontManagerRegisterFontsForURL(fontURL as CFURL, .process, nil)
    }
}

struct PixelText: View {
    let text: String
    var size: CGFloat = 12
    var color: Color = RetroColors.textPrimary

    var body: some View {
        Text(text)
            .font(RetroFonts.pixel(size: size))
            .foregroundStyle(color)
    }
}
