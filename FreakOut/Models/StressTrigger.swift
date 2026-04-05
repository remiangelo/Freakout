//
//  StressTrigger.swift
//  FreakOut
//

import Foundation

enum StressTrigger: String, Codable, CaseIterable, Identifiable {
    case work
    case relationships
    case health
    case finances
    case family
    case school
    case socialMedia
    case sleep
    case traffic
    case news
    case loneliness
    case other

    var id: String { rawValue }

    var label: String {
        switch self {
        case .work: return "Work"
        case .relationships: return "Relationships"
        case .health: return "Health"
        case .finances: return "Finances"
        case .family: return "Family"
        case .school: return "School"
        case .socialMedia: return "Social Media"
        case .sleep: return "Sleep"
        case .traffic: return "Traffic"
        case .news: return "News"
        case .loneliness: return "Loneliness"
        case .other: return "Other"
        }
    }

    var icon: String {
        switch self {
        case .work: return "briefcase.fill"
        case .relationships: return "heart.fill"
        case .health: return "cross.fill"
        case .finances: return "dollarsign.circle.fill"
        case .family: return "house.fill"
        case .school: return "book.fill"
        case .socialMedia: return "iphone"
        case .sleep: return "moon.fill"
        case .traffic: return "car.fill"
        case .news: return "newspaper.fill"
        case .loneliness: return "person.fill"
        case .other: return "ellipsis.circle.fill"
        }
    }

    var pixelIconType: PixelIconType {
        switch self {
        case .work: return .briefcase
        case .relationships: return .heart
        case .health: return .healthCross
        case .finances: return .dollar
        case .family: return .house
        case .school: return .book
        case .socialMedia: return .phone
        case .sleep: return .moon
        case .traffic: return .car
        case .news: return .newspaper
        case .loneliness: return .person
        case .other: return .ellipsis
        }
    }
}
