//
//  ProviderMatchingTests.swift
//  lokaldeCaseStudyTests
//

import Testing
@testable import lokaldeCaseStudy

@Suite("Provider.matches")
struct ProviderMatchingTests {

    private let provider = MockProviders.all[0] // Dr. Ayse Demir, Turkey/Istanbul, Cardiology

    @Test("Empty query matches every provider")
    func emptyQuery_matches() {
        #expect(provider.matches(ProviderQuery()))
    }

    @Test("Country filter")
    func countryFilter() {
        let matching = ProviderQuery(countryIDs: [provider.country.id])
        let missing = ProviderQuery(countryIDs: ["xx"])
        #expect(provider.matches(matching))
        #expect(!provider.matches(missing))
    }

    @Test("City filter")
    func cityFilter() {
        let matching = ProviderQuery(cityIDs: [provider.city.id])
        let missing = ProviderQuery(cityIDs: ["xx"])
        #expect(provider.matches(matching))
        #expect(!provider.matches(missing))
    }

    @Test("Specialty filter")
    func specialtyFilter() {
        guard let specialtyID = provider.specialty?.id else {
            Issue.record("Fixture provider must have a specialty")
            return
        }
        let matching = ProviderQuery(specialtyIDs: [specialtyID])
        let missing = ProviderQuery(specialtyIDs: ["xx"])
        #expect(provider.matches(matching))
        #expect(!provider.matches(missing))
    }

    @Test("ProviderType filter excludes providers without a type")
    func typeFilter() {
        // Dr. Ayse Demir has type == nil, so any non-empty type
        // selection should exclude her.
        let withType = ProviderQuery(providerTypes: [.clinic])
        #expect(!provider.matches(withType))

        // A provider with `.hospital` type should match a query
        // asking for `.hospital`.
        let hospital = MockProviders.all.first { $0.type == .hospital }!
        let matching = ProviderQuery(providerTypes: [.hospital])
        #expect(hospital.matches(matching))
    }

    @Test("Search is case-insensitive and trimmed")
    func searchText() {
        let upper = ProviderQuery(searchText: "  AYSE  ")
        #expect(provider.matches(upper))

        let miss = ProviderQuery(searchText: "zzzz")
        #expect(!provider.matches(miss))

        let bySpecialty = ProviderQuery(searchText: "cardio")
        #expect(provider.matches(bySpecialty))

        let byCity = ProviderQuery(searchText: "istanbul")
        #expect(provider.matches(byCity))
    }

    @Test("All filters combine with AND semantics")
    func combined_andSemantics() {
        let specialtyID = provider.specialty?.id ?? ""
        let matching = ProviderQuery(
            searchText: "ayse",
            countryIDs: [provider.country.id],
            cityIDs: [provider.city.id],
            specialtyIDs: [specialtyID]
        )
        #expect(provider.matches(matching))

        // One mismatch should fail the whole query.
        let breakingCountry = ProviderQuery(
            searchText: "ayse",
            countryIDs: ["xx"],
            cityIDs: [provider.city.id],
            specialtyIDs: [specialtyID]
        )
        #expect(!provider.matches(breakingCountry))
    }

    @Test("Specialty filter excludes providers with no specialty")
    func specialtyFilter_excludesNilSpecialty() {
        // Pharmacies and laboratories carry `specialty == nil`.
        guard let pharmacy = MockProviders.all.first(where: { $0.type == .pharmacy }) else {
            Issue.record("No pharmacy provider in mock data")
            return
        }
        #expect(pharmacy.specialty == nil)

        // A specialty filter must exclude it.
        let query = ProviderQuery(specialtyIDs: ["cardiology"])
        #expect(!pharmacy.matches(query))

        // But it should still match when no specialty filter is set.
        let noSpecialty = ProviderQuery(providerTypes: [.pharmacy])
        #expect(pharmacy.matches(noSpecialty))
    }
}
