//
//  ProviderQuery.swift
//  lokaldeCaseStudy
//
//  Value type that holds the full search + filter + sort state. The
//  type is `Hashable` so SwiftUI's `.task(id:)` can diff it directly,
//  reloading the list whenever any field changes.
//

import Foundation

struct ProviderQuery: Hashable {
    var searchText: String
    var countryIDs: Set<String>
    var cityIDs: Set<String>
    var specialtyIDs: Set<String>
    var providerTypes: Set<ProviderType>
    var sort: SortOption

    nonisolated init(
        searchText: String = "",
        countryIDs: Set<String> = [],
        cityIDs: Set<String> = [],
        specialtyIDs: Set<String> = [],
        providerTypes: Set<ProviderType> = [],
        sort: SortOption = .recommended
    ) {
        self.searchText = searchText
        self.countryIDs = countryIDs
        self.cityIDs = cityIDs
        self.specialtyIDs = specialtyIDs
        self.providerTypes = providerTypes
        self.sort = sort
    }

    var hasActiveFilters: Bool {
        !countryIDs.isEmpty
            || !cityIDs.isEmpty
            || !specialtyIDs.isEmpty
            || !providerTypes.isEmpty
            || sort != .recommended
    }

    var hasActiveSearch: Bool {
        !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var isPristine: Bool {
        !hasActiveSearch && !hasActiveFilters
    }

    func clearedFilters() -> ProviderQuery {
        ProviderQuery(searchText: searchText)
    }
}
