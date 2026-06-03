//
//  ProviderListVM.swift
//  lokaldeCaseStudy
//
//  Owns search/filter query state and the loaded provider list.
//  All UI-facing state changes happen on the MainActor so SwiftUI
//  observation is always thread-safe.
//
//  State model is intentionally split into orthogonal fields rather
//  than a single `DataState` enum: once `providers` is populated it
//  stays visible across reloads, cancellations and transient errors,
//  so the screen never collapses back to a spinner while we already
//  have data to show.
//

import Foundation

@MainActor
@Observable
final class ProviderListVM {
    // MARK: - Public state
    var query: ProviderQuery
    private(set) var providers: [Provider] = []
    private(set) var lookups: LookupBundle = .empty
    private(set) var isLoading: Bool = false
    private(set) var errorMessage: String?
    private(set) var hasLoadedOnce: Bool = false
    var searchText: String {
        didSet {
            guard searchText != oldValue else { return }
            scheduleSearchUpdate()
        }
    }

    // MARK: - Computed helpers
    var hasActiveFilters: Bool { query.hasActiveFilters }

    /// One chip per concrete selection, resolved from the lookup
    /// bundle so the chip bar never has to know about repositories
    /// or mock data sources.
    var activeFilterChips: [FilterChip] {
        var chips: [FilterChip] = []

        for countryID in query.countryIDs.sorted() {
            if let country = lookups.country(id: countryID) {
                chips.append(.init(kind: .country, valueID: country.id, label: country.localizedName))
            }
        }
        for cityID in query.cityIDs.sorted() {
            if let city = lookups.city(id: cityID) {
                chips.append(.init(kind: .city, valueID: city.id, label: city.localizedName))
            }
        }
        for specialtyID in query.specialtyIDs.sorted() {
            if let specialty = lookups.specialty(id: specialtyID) {
                chips.append(.init(kind: .specialty, valueID: specialty.id, label: specialty.localizedName))
            }
        }
        for type in query.providerTypes.sorted(by: { $0.rawValue < $1.rawValue }) {
            chips.append(.init(kind: .providerType, valueID: type.rawValue, label: type.displayName))
        }
        return chips
    }

    // MARK: - Dependencies
    private let providerRepository: ProviderRepositoryType
    private var searchDebounceTask: Task<Void, Never>?

    /// Tracks whether `fetchLookups` has succeeded at least once.
    /// Using an explicit flag (instead of `lookups.countries.isEmpty`)
    /// keeps the "load only when missing" guarantee even if the first
    /// `load()` is cancelled before assigning `lookups`, which would
    /// otherwise leave the next call to refetch the lookup bundle.
    private var lookupsLoaded: Bool = false

    // MARK: - Init
    init(
        providerRepository: ProviderRepositoryType,
        initialQuery: ProviderQuery = ProviderQuery()
    ) {
        self.providerRepository = providerRepository
        self.query = initialQuery
        self.searchText = initialQuery.searchText
    }

    // MARK: - Lifecycle

    /// Loads providers for the current query. Called by the view via
    /// `.task(id: vm.query)`, so any change to filters, sort or
    /// debounced search text triggers a reload.
    func load() async {
        isLoading = true
        errorMessage = nil
        do {
            if !lookupsLoaded {
                async let providersTask = providerRepository.fetchProviders(query: query)
                async let lookupsTask = providerRepository.fetchLookups()
                let fetchedProviders = try await providersTask
                let fetchedLookups = try await lookupsTask
                providers = fetchedProviders
                lookups = fetchedLookups
                lookupsLoaded = true
            } else {
                providers = try await providerRepository.fetchProviders(query: query)
            }
            hasLoadedOnce = true
            isLoading = false
        } catch is CancellationError {
            // Owned by the next load() invocation; do not touch state.
            return
        } catch {
            errorMessage = error.localizedDescription
            hasLoadedOnce = true
            isLoading = false
        }
    }

    // MARK: - Intents

    func applyFilters(_ updated: ProviderQuery) {
        query = ProviderQuery(
            searchText: query.searchText,
            countryIDs: updated.countryIDs,
            cityIDs: updated.cityIDs,
            specialtyIDs: updated.specialtyIDs,
            providerTypes: updated.providerTypes,
            sort: updated.sort
        )
    }

    func clearFilters() {
        guard query.hasActiveFilters else { return }
        query = query.clearedFilters()
    }

    func remove(chip: FilterChip) {
        switch chip.kind {
        case .country:
            query.countryIDs.remove(chip.valueID)
            query.cityIDs.subtract(lookups.cityIDs(forCountryID: chip.valueID))
        case .city:
            query.cityIDs.remove(chip.valueID)
        case .specialty:
            query.specialtyIDs.remove(chip.valueID)
        case .providerType:
            if let type = ProviderType(rawValue: chip.valueID) {
                query.providerTypes.remove(type)
            }
        }
    }

    func setSort(_ sort: SortOption) {
        guard query.sort != sort else { return }
        query.sort = sort
    }

    // MARK: - Search debounce

    /// Schedules a 300ms-debounced copy of the bound search text into
    /// the canonical `query.searchText`. Uses `[weak self]` so that
    /// when the VM is deallocated mid-flight the trailing task
    /// silently no-ops on the next wake-up — replacing the need for
    /// a `deinit { searchDebounceTask?.cancel() }` (which can't touch
    /// MainActor-isolated state from a nonisolated deinit context).
    private func scheduleSearchUpdate() {
        searchDebounceTask?.cancel()
        searchDebounceTask = Task { [weak self, searchText] in
            try? await Task.sleep(for: .seconds(0.3))
            guard !Task.isCancelled, let self else { return }
            if self.query.searchText != searchText {
                self.query.searchText = searchText
            }
        }
    }
}
