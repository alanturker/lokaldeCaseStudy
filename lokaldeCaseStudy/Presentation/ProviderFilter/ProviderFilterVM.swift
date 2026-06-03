//
//  ProviderFilterVM.swift
//  lokaldeCaseStudy
//
//  Owns the draft filter state shown in the modal sheet. State is
//  organised as orthogonal fields (data / loading / error / loaded)
//  for the same reasons documented on ProviderListVM.
//

import Foundation

@MainActor
@Observable
final class ProviderFilterVM {
    // MARK: - Public state
    var draft: ProviderQuery

    private(set) var lookups: LookupBundle?
    private(set) var isLoading: Bool = false
    private(set) var errorMessage: String?
    private(set) var hasLoadedOnce: Bool = false

    /// Cities available for the currently selected countries. With an
    /// empty country selection we surface no cities so the user is
    /// nudged to pick a country first (matches the UX of the previous
    /// single-select picker).
    var availableCities: [City] {
        guard let cities = lookups?.cities, !draft.countryIDs.isEmpty else { return [] }
        return cities.filter { draft.countryIDs.contains($0.countryID) }
    }

    // MARK: - Summaries

    /// Human-readable preview of the current draft selections, one
    /// per filter category. Used by the section rows so each row can
    /// show "Turkey, Germany +1" without re-implementing the lookup.
    var countrySummary: String {
        summary(
            for: draft.countryIDs,
            in: lookups?.countries ?? [],
            labelKey: \.localizedName
        )
    }

    var citySummary: String {
        summary(
            for: draft.cityIDs,
            in: lookups?.cities ?? [],
            labelKey: \.localizedName
        )
    }

    var specialtySummary: String {
        summary(
            for: draft.specialtyIDs,
            in: lookups?.specialties ?? [],
            labelKey: \.localizedName
        )
    }

    var providerTypeSummary: String {
        Self.preview(of: draft.providerTypes.map(\.displayName).sorted())
    }

    // MARK: - Dependencies
    private let providerRepository: ProviderRepositoryType

    // MARK: - Init
    init(providerRepository: ProviderRepositoryType, initialQuery: ProviderQuery) {
        self.providerRepository = providerRepository
        self.draft = initialQuery
    }

    // MARK: - Lifecycle
    func loadOptions() async {
        guard lookups == nil else { return }
        isLoading = true
        errorMessage = nil
        do {
            lookups = try await providerRepository.fetchLookups()
            hasLoadedOnce = true
            isLoading = false
        } catch is CancellationError {
            return
        } catch {
            errorMessage = error.localizedDescription
            hasLoadedOnce = true
            isLoading = false
        }
    }

    // MARK: - Country / City selection

    /// Replaces the country selection wholesale and prunes city
    /// selections that no longer belong to any selected country, so
    /// the draft never holds dangling city IDs.
    func setCountries(_ ids: Set<String>) {
        draft.countryIDs = ids
        guard let allCities = lookups?.cities else { return }
        let validCityIDs = Set(
            allCities
                .filter { ids.contains($0.countryID) }
                .map(\.id)
        )
        draft.cityIDs.formIntersection(validCityIDs)
    }

    func setCities(_ ids: Set<String>) {
        draft.cityIDs = ids
    }

    func setSpecialties(_ ids: Set<String>) {
        draft.specialtyIDs = ids
    }

    func setProviderTypes(_ types: Set<ProviderType>) {
        draft.providerTypes = types
    }

    func setSort(_ sort: SortOption) {
        draft.sort = sort
    }

    func reset() {
        draft = draft.clearedFilters()
    }

    // MARK: - Summary helpers

    /// Resolves selected IDs to display labels via the supplied
    /// key path, then forwards to `preview(of:)` for the final
    /// "A, B +N" formatting.
    private func summary<Item: Identifiable>(
        for ids: Set<String>,
        in items: [Item],
        labelKey: KeyPath<Item, String>
    ) -> String where Item.ID == String {
        guard !ids.isEmpty else { return "filter.row.summary.any".localized }
        let names = items
            .filter { ids.contains($0.id) }
            .map { $0[keyPath: labelKey] }
            .sorted()
        return Self.preview(of: names)
    }

    /// Renders a short preview like "Turkey, Germany +1" when more
    /// than two items are selected, so the row stays a single tidy
    /// line on every device width.
    private static func preview(of names: [String]) -> String {
        switch names.count {
        case 0: return "filter.row.summary.any".localized
        case 1: return names[0]
        case 2: return "\(names[0]), \(names[1])"
        default:
            let extra = names.count - 2
            return "\(names[0]), \(names[1]) +\(extra)"
        }
    }
}
