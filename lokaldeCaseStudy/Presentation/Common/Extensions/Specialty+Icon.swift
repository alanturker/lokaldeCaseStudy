//
//  Specialty+Icon.swift
//  lokaldeCaseStudy
//
//  Resolves a specialty to its preferred SF Symbol. Lives in the
//  presentation layer so the domain `Specialty` value type stays
//  free of UI concerns.
//
//  New specialty ids that are not mapped here gracefully fall back
//  to `stethoscope`, so a future remote backend can introduce
//  specialties without crashing the UI.
//

import Foundation

extension Specialty: IconRepresentable {
    var systemImageName: String {
        switch id {
        case "cardiology":       return "heart.fill"
        case "dermatology":      return "hand.raised.fill"
        case "pediatrics":       return "figure.and.child.holdinghands"
        case "orthopedics":      return "figure.walk"
        case "neurology":        return "brain.head.profile"
        case "dentistry":        return "mouth.fill"
        case "ophthalmology":    return "eye.fill"
        case "psychiatry":       return "brain"
        case "general_practice": return "stethoscope"
        case "veterinary":       return "pawprint.fill"
        case "dietetics":        return "leaf.fill"
        default:                 return "stethoscope"
        }
    }
}
