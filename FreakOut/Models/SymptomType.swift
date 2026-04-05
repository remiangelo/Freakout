//
//  SymptomType.swift
//  FreakOut
//

import Foundation

enum SymptomType: String, Codable, CaseIterable, Identifiable {
    // Physical
    case headache
    case muscleTension
    case fatigue
    case stomachache
    case rapidHeartbeat
    case sweating

    // Emotional
    case irritability
    case restlessness
    case overwhelm
    case brainFog
    case tearfulness
    case numbness

    var id: String { rawValue }

    var label: String {
        switch self {
        case .headache: return "Headache"
        case .muscleTension: return "Muscle Tension"
        case .fatigue: return "Fatigue"
        case .stomachache: return "Stomachache"
        case .rapidHeartbeat: return "Rapid Heartbeat"
        case .sweating: return "Sweating"
        case .irritability: return "Irritability"
        case .restlessness: return "Restlessness"
        case .overwhelm: return "Overwhelm"
        case .brainFog: return "Brain Fog"
        case .tearfulness: return "Tearfulness"
        case .numbness: return "Numbness"
        }
    }

    var icon: String {
        switch self {
        case .headache: return "brain.head.profile"
        case .muscleTension: return "figure.arms.open"
        case .fatigue: return "battery.25percent"
        case .stomachache: return "stomach"
        case .rapidHeartbeat: return "heart.bolt.fill"
        case .sweating: return "drop.fill"
        case .irritability: return "bolt.fill"
        case .restlessness: return "arrow.left.arrow.right"
        case .overwhelm: return "tornado"
        case .brainFog: return "cloud.fog.fill"
        case .tearfulness: return "drop.triangle.fill"
        case .numbness: return "circle.dashed"
        }
    }

    var pixelIconType: PixelIconType {
        switch self {
        case .headache: return .brain
        case .muscleTension: return .muscle
        case .fatigue: return .battery
        case .stomachache: return .stomach
        case .rapidHeartbeat: return .heartBolt
        case .sweating: return .droplet
        case .irritability: return .bolt
        case .restlessness: return .arrows
        case .overwhelm: return .tornado
        case .brainFog: return .cloudFog
        case .tearfulness: return .dropTriangle
        case .numbness: return .circleDashed
        }
    }

    var isPhysical: Bool {
        switch self {
        case .headache, .muscleTension, .fatigue, .stomachache, .rapidHeartbeat, .sweating:
            return true
        default:
            return false
        }
    }
}
