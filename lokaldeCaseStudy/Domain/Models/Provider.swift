//
//  Provider.swift
//  lokaldeCaseStudy
//
//  Core domain model for a provider (doctor, clinic, hospital, etc.).
//  Optional fields model the real world where partial data is common.
//

import Foundation

struct Provider: Identifiable, Hashable {
    let id: String
    let name: String
    /// Optional because facility providers (pharmacies, laboratories)
    /// do not carry a medical specialty; their classification is
    /// `type` instead. Doctors and clinics always supply a specialty.
    let specialty: Specialty?
    let type: ProviderType?
    let country: Country
    let city: City
    let rating: Double?
    let reviewCount: Int?
    let bio: String?
    let imageURL: URL?
    let contact: ProviderContact

    var initials: String {
        let parts = name
            .split(separator: " ")
            .prefix(2)
            .compactMap { $0.first.map(String.init) }
        return parts.joined().uppercased()
    }
}
