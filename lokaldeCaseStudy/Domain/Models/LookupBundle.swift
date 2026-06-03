//
//  LookupBundle.swift
//  lokaldeCaseStudy
//
//  Aggregated value type carrying every reference list the UI needs
//  to resolve filter selections (countries / cities / specialties)
//  back into display-friendly models. Returned by the repository as
//  a single round trip so callers never have to compose three
//  separate fetches.
//

import Foundation

struct LookupBundle: Hashable {
    let countries: [Country]
    let cities: [City]
    let specialties: [Specialty]

    static let empty = LookupBundle(countries: [], cities: [], specialties: [])

    func country(id: String) -> Country? {
        countries.first { $0.id == id }
    }

    func city(id: String) -> City? {
        cities.first { $0.id == id }
    }

    func specialty(id: String) -> Specialty? {
        specialties.first { $0.id == id }
    }

    func cities(forCountryID countryID: String) -> [City] {
        cities.filter { $0.countryID == countryID }
    }

    func cityIDs(forCountryID countryID: String) -> Set<String> {
        Set(cities.lazy.filter { $0.countryID == countryID }.map(\.id))
    }
}
