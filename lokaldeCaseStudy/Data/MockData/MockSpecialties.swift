//
//  MockSpecialties.swift
//  lokaldeCaseStudy
//

import Foundation

enum MockSpecialties {
    static let cardiology      = Specialty(id: "cardiology",      name: "Cardiology")
    static let dermatology     = Specialty(id: "dermatology",     name: "Dermatology")
    static let pediatrics      = Specialty(id: "pediatrics",      name: "Pediatrics")
    static let orthopedics     = Specialty(id: "orthopedics",     name: "Orthopedics")
    static let neurology       = Specialty(id: "neurology",       name: "Neurology")
    static let dentistry       = Specialty(id: "dentistry",       name: "Dentistry")
    static let ophthalmology   = Specialty(id: "ophthalmology",   name: "Ophthalmology")
    static let psychiatry      = Specialty(id: "psychiatry",      name: "Psychiatry")
    static let generalPractice = Specialty(id: "general_practice", name: "General Practice")
    static let veterinary      = Specialty(id: "veterinary",      name: "Veterinary")
    static let dietetics       = Specialty(id: "dietetics",       name: "Dietetics")

    static let all: [Specialty] = [
        cardiology,
        dermatology,
        pediatrics,
        orthopedics,
        neurology,
        dentistry,
        ophthalmology,
        psychiatry,
        generalPractice,
        veterinary,
        dietetics
    ]
}
