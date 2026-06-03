//
//  FilterChip.swift
//  lokaldeCaseStudy
//
//  Presentation-level model for a single active filter. One chip is
//  produced per selected value (one per country, one per city, etc.)
//  so the chip bar can render and remove selections individually.
//

import Foundation

struct FilterChip: Identifiable, Hashable {
    enum Kind: String, CaseIterable {
        case country, city, specialty, providerType

        var systemImageName: String {
            switch self {
            case .country:      return "globe"
            case .city:         return "building.2.fill"
            case .specialty:    return "stethoscope"
            case .providerType: return "cross.case.fill"
            }
        }
    }

    let kind: Kind
    let valueID: String
    let label: String

    var id: String { "\(kind.rawValue)-\(valueID)" }
}
