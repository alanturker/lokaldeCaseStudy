//
//  ProviderQueryTests.swift
//  lokaldeCaseStudyTests
//

import Testing
@testable import lokaldeCaseStudy

@Suite("ProviderQuery")
struct ProviderQueryTests {

    @Test("hasActiveFilters is false on a fresh query")
    func pristineQuery_hasNoActiveFilters() {
        let query = ProviderQuery()
        #expect(!query.hasActiveFilters)
        #expect(!query.hasActiveSearch)
        #expect(query.isPristine)
    }

    @Test("hasActiveFilters reflects every filter set")
    func hasActiveFilters_setIndividually() {
        var query = ProviderQuery()

        query.countryIDs = ["tr"]
        #expect(query.hasActiveFilters)

        query = ProviderQuery()
        query.cityIDs = ["ist"]
        #expect(query.hasActiveFilters)

        query = ProviderQuery()
        query.specialtyIDs = ["cardiology"]
        #expect(query.hasActiveFilters)

        query = ProviderQuery()
        query.providerTypes = [.clinic]
        #expect(query.hasActiveFilters)

        query = ProviderQuery()
        query.sort = .ratingHigh
        #expect(query.hasActiveFilters)
    }

    @Test("hasActiveSearch trims whitespace")
    func hasActiveSearch_ignoresWhitespace() {
        let blank = ProviderQuery(searchText: "   ")
        #expect(!blank.hasActiveSearch)

        let real = ProviderQuery(searchText: "  card ")
        #expect(real.hasActiveSearch)
    }

    @Test("clearedFilters preserves searchText but drops every filter")
    func clearedFilters_preservesSearch() {
        let query = ProviderQuery(
            searchText: "card",
            countryIDs: ["tr"],
            cityIDs: ["ist"],
            specialtyIDs: ["cardiology"],
            providerTypes: [.clinic],
            sort: .ratingHigh
        )
        let cleared = query.clearedFilters()

        #expect(cleared.searchText == "card")
        #expect(cleared.countryIDs.isEmpty)
        #expect(cleared.cityIDs.isEmpty)
        #expect(cleared.specialtyIDs.isEmpty)
        #expect(cleared.providerTypes.isEmpty)
        #expect(cleared.sort == .recommended)
    }

    @Test("equality is order-independent on sets")
    func equality_isOrderIndependent() {
        let lhs = ProviderQuery(countryIDs: ["tr", "de"])
        let rhs = ProviderQuery(countryIDs: ["de", "tr"])
        #expect(lhs == rhs)
        #expect(lhs.hashValue == rhs.hashValue)
    }
}
