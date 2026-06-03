//
//  ProviderFilterVMTests.swift
//  lokaldeCaseStudyTests
//

import Testing
@testable import lokaldeCaseStudy

@Suite("ProviderFilterVM")
@MainActor
struct ProviderFilterVMTests {

    private func makeFixtures(initialQuery: ProviderQuery = ProviderQuery())
    -> (StubProviderRepository, ProviderFilterVM)
    {
        let repo = StubProviderRepository()
        repo.lookupsResult = LookupBundle(
            countries: MockCountries.all,
            cities: MockCities.all,
            specialties: MockSpecialties.all
        )
        let vm = ProviderFilterVM(providerRepository: repo, initialQuery: initialQuery)
        return (repo, vm)
    }

    @Test("loadOptions populates lookups exactly once")
    func loadOptions_loadsOnce() async {
        let (repo, vm) = makeFixtures()
        await vm.loadOptions()
        await vm.loadOptions()
        await vm.loadOptions()

        #expect(vm.lookups != nil)
        #expect(vm.hasLoadedOnce)
        #expect(repo.fetchLookupsCallCount == 1)
    }

    @Test("availableCities is empty when no country is selected")
    func availableCities_emptyWithoutCountry() async {
        let (_, vm) = makeFixtures()
        await vm.loadOptions()
        #expect(vm.availableCities.isEmpty)
    }

    @Test("availableCities scopes to the selected countries")
    func availableCities_scopesToSelection() async {
        let (_, vm) = makeFixtures(initialQuery: ProviderQuery(countryIDs: ["tr"]))
        await vm.loadOptions()
        #expect(!vm.availableCities.isEmpty)
        #expect(vm.availableCities.allSatisfy { $0.countryID == "tr" })
    }

    @Test("setCountries prunes city selections that no longer apply")
    func setCountries_prunesCities() async {
        let (_, vm) = makeFixtures(initialQuery: ProviderQuery(
            countryIDs: ["tr"],
            cityIDs: ["ist", "ank"]
        ))
        await vm.loadOptions()

        // Switch to Germany — Turkish city ids must drop out.
        vm.setCountries(["de"])
        #expect(vm.draft.cityIDs.isEmpty)
    }

    @Test("Failure path surfaces an error and stops the spinner")
    func loadOptions_error() async {
        let (repo, vm) = makeFixtures()
        repo.nextError = ProviderRepositoryError.randomFailure

        await vm.loadOptions()

        #expect(vm.lookups == nil)
        #expect(vm.errorMessage != nil)
        #expect(vm.hasLoadedOnce)
        #expect(!vm.isLoading)
    }

    @Test("Summaries reflect the current draft")
    func summaries_reflectDraft() async {
        let (_, vm) = makeFixtures(initialQuery: ProviderQuery(
            countryIDs: ["tr"],
            cityIDs: ["ist"],
            specialtyIDs: ["cardiology"],
            providerTypes: [.clinic]
        ))
        await vm.loadOptions()

        #expect(vm.countrySummary != "filter.row.summary.any".localized)
        #expect(vm.citySummary != "filter.row.summary.any".localized)
        #expect(vm.specialtySummary != "filter.row.summary.any".localized)
        #expect(vm.providerTypeSummary != "filter.row.summary.any".localized)
    }

    @Test("reset clears every filter")
    func reset_clears() async {
        let (_, vm) = makeFixtures(initialQuery: ProviderQuery(
            countryIDs: ["tr"],
            specialtyIDs: ["cardiology"]
        ))
        await vm.loadOptions()

        vm.reset()

        #expect(!vm.draft.hasActiveFilters)
    }
}
