//
//  LookupBundleTests.swift
//  lokaldeCaseStudyTests
//

import Testing
@testable import lokaldeCaseStudy

@Suite("LookupBundle")
struct LookupBundleTests {

    private let bundle = LookupBundle(
        countries: MockCountries.all,
        cities: MockCities.all,
        specialties: MockSpecialties.all
    )

    @Test("country(id:) resolves a known id")
    func resolveCountry() {
        #expect(bundle.country(id: "tr")?.name == "Turkey")
        #expect(bundle.country(id: "xx") == nil)
    }

    @Test("city(id:) resolves a known id")
    func resolveCity() {
        #expect(bundle.city(id: "ist")?.name == "Istanbul")
        #expect(bundle.city(id: "xx") == nil)
    }

    @Test("specialty(id:) resolves a known id")
    func resolveSpecialty() {
        #expect(bundle.specialty(id: "cardiology")?.name == "Cardiology")
        #expect(bundle.specialty(id: "xx") == nil)
    }

    @Test("cities(forCountryID:) returns only the matching cities")
    func citiesForCountry() {
        let turkishCities = bundle.cities(forCountryID: "tr")
        #expect(!turkishCities.isEmpty)
        #expect(turkishCities.allSatisfy { $0.countryID == "tr" })
    }

    @Test("cityIDs(forCountryID:) returns the matching city ids")
    func cityIDsForCountry() {
        let ids = bundle.cityIDs(forCountryID: "tr")
        let expected = Set(MockCities.all.lazy.filter { $0.countryID == "tr" }.map(\.id))
        #expect(ids == expected)
    }

    @Test("empty constant has empty arrays")
    func empty() {
        let empty = LookupBundle.empty
        #expect(empty.countries.isEmpty)
        #expect(empty.cities.isEmpty)
        #expect(empty.specialties.isEmpty)
    }
}
