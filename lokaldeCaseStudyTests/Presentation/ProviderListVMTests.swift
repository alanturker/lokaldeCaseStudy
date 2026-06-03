//
//  ProviderListVMTests.swift
//  lokaldeCaseStudyTests
//

import Testing
import Foundation
@testable import lokaldeCaseStudy

@Suite("ProviderListVM")
@MainActor
struct ProviderListVMTests {

    private func makeFixtures() -> (StubProviderRepository, [Provider], LookupBundle) {
        let repo = StubProviderRepository()
        let providers = Array(MockProviders.all.prefix(3))
        let lookups = LookupBundle(
            countries: MockCountries.all,
            cities: MockCities.all,
            specialties: MockSpecialties.all
        )
        repo.providersResult = providers
        repo.lookupsResult = lookups
        return (repo, providers, lookups)
    }

    @Test("First load fetches providers and lookups")
    func load_firstTime_fetchesBoth() async {
        let (repo, providers, _) = makeFixtures()
        let vm = ProviderListVM(providerRepository: repo)

        await vm.load()

        #expect(vm.providers.map(\.id) == providers.map(\.id))
        #expect(vm.hasLoadedOnce)
        #expect(!vm.isLoading)
        #expect(vm.errorMessage == nil)
        #expect(repo.fetchLookupsCallCount == 1)
        #expect(repo.fetchProvidersCallCount == 1)
    }

    @Test("Subsequent loads skip lookup re-fetch")
    func load_doesNotRefetchLookups() async {
        let (repo, _, _) = makeFixtures()
        let vm = ProviderListVM(providerRepository: repo)

        await vm.load()
        await vm.load()
        await vm.load()

        #expect(repo.fetchLookupsCallCount == 1)
        #expect(repo.fetchProvidersCallCount == 3)
    }

    @Test("Failed load surfaces an error message and keeps existing providers")
    func load_error_doesNotWipeProviders() async {
        let (repo, providers, _) = makeFixtures()
        let vm = ProviderListVM(providerRepository: repo)
        await vm.load()
        #expect(vm.providers.count == providers.count)

        repo.nextError = ProviderRepositoryError.randomFailure
        await vm.load()

        #expect(vm.errorMessage != nil)
        #expect(vm.providers.count == providers.count)
        #expect(!vm.isLoading)
    }

    @Test("clearFilters resets every filter but keeps the search text")
    func clearFilters_keepsSearch() {
        let (repo, _, _) = makeFixtures()
        let vm = ProviderListVM(
            providerRepository: repo,
            initialQuery: ProviderQuery(
                searchText: "card",
                countryIDs: ["tr"],
                cityIDs: ["ist"],
                specialtyIDs: ["cardiology"],
                providerTypes: [.clinic],
                sort: .ratingHigh
            )
        )

        vm.clearFilters()

        #expect(vm.query.searchText == "card")
        #expect(vm.query.countryIDs.isEmpty)
        #expect(vm.query.cityIDs.isEmpty)
        #expect(vm.query.specialtyIDs.isEmpty)
        #expect(vm.query.providerTypes.isEmpty)
        #expect(vm.query.sort == .recommended)
    }

    @Test("Removing a country chip prunes its cities")
    func removeCountryChip_prunesCities() async {
        let (repo, _, _) = makeFixtures()
        let vm = ProviderListVM(
            providerRepository: repo,
            initialQuery: ProviderQuery(
                countryIDs: ["tr"],
                cityIDs: ["ist", "ank"]
            )
        )
        await vm.load() // populate lookups so cityIDs(forCountryID:) works

        let chip = FilterChip(kind: .country, valueID: "tr", label: "Turkey")
        vm.remove(chip: chip)

        #expect(vm.query.countryIDs.isEmpty)
        #expect(vm.query.cityIDs.isEmpty)
    }

    @Test("activeFilterChips resolves IDs to display labels")
    func activeFilterChips() async {
        let (repo, _, _) = makeFixtures()
        let vm = ProviderListVM(
            providerRepository: repo,
            initialQuery: ProviderQuery(
                countryIDs: ["tr"],
                cityIDs: ["ist"],
                specialtyIDs: ["cardiology"],
                providerTypes: [.clinic]
            )
        )
        await vm.load()

        let kinds = Set(vm.activeFilterChips.map(\.kind))
        #expect(kinds == Set([.country, .city, .specialty, .providerType]))
    }

    @Test("setSort short-circuits when value is unchanged")
    func setSort_skipsUnchanged() async {
        let (repo, _, _) = makeFixtures()
        let vm = ProviderListVM(providerRepository: repo)
        let initialQuery = vm.query

        vm.setSort(.recommended) // already the default

        #expect(vm.query == initialQuery)
    }

    @Test("Search text is debounced into the query")
    func searchDebounce_appliesAfterDelay() async throws {
        let (repo, _, _) = makeFixtures()
        let vm = ProviderListVM(providerRepository: repo)

        vm.searchText = "ayse"
        // Wait slightly longer than the 300ms debounce window.
        try await Task.sleep(for: .milliseconds(450))

        #expect(vm.query.searchText == "ayse")
    }
}
