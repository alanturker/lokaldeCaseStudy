//
//  Specialty.swift
//  lokaldeCaseStudy
//
//  Pure domain value type. Display-only concerns (icon, color, etc.)
//  live in `Presentation/Common/Extensions/Specialty+Icon.swift` so
//  the domain layer carries zero UI knowledge.
//

import Foundation

struct Specialty: Identifiable, Hashable {
    let id: String
    let name: String
}
