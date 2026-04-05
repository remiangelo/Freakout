//
//  MoodType.swift
//  FreakOut
//

import SwiftUI

enum MoodType: String, Codable, CaseIterable, Identifiable {
    case happy
    case calm
    case neutral
    case anxious
    case sad
    case angry
    case tired
    case energetic
    case stressed

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .happy: return "😊"
        case .calm: return "😌"
        case .neutral: return "😐"
        case .anxious: return "😰"
        case .sad: return "😢"
        case .angry: return "😤"
        case .tired: return "😴"
        case .energetic: return "⚡"
        case .stressed: return "😫"
        }
    }

    var label: String {
        rawValue.capitalized
    }

    var color: Color {
        switch self {
        case .happy: return RetroColors.nesGreen
        case .calm: return RetroColors.nesCyan
        case .neutral: return RetroColors.nesLightGray
        case .anxious: return RetroColors.nesYellow
        case .sad: return RetroColors.nesBlue
        case .angry: return RetroColors.nesRed
        case .tired: return RetroColors.nesPurple
        case .energetic: return RetroColors.nesOrange
        case .stressed: return RetroColors.nesMagenta
        }
    }

    var pixelIconType: PixelIconType {
        switch self {
        case .happy: return .faceHappy
        case .calm: return .faceCalm
        case .neutral: return .faceNeutral
        case .anxious: return .faceAnxious
        case .sad: return .faceSad
        case .angry: return .faceAngry
        case .tired: return .faceTired
        case .energetic: return .faceEnergetic
        case .stressed: return .faceStressed
        }
    }

    var particleType: ParticleType {
        switch self {
        case .happy: return .stars
        case .calm: return .stars
        case .neutral: return .stars
        case .anxious: return .sparks
        case .sad: return .drops
        case .angry: return .bolts
        case .tired: return .zzz
        case .energetic: return .sparks
        case .stressed: return .bolts
        }
    }
}

enum ParticleType: String {
    case stars
    case sparks
    case drops
    case bolts
    case zzz
}
