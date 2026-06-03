//
//  Provider+Matching.swift
//  lokaldeCaseStudy
//
//  Pure predicate that decides whether a provider satisfies the
//  current query. Lives in the domain layer so it can be unit-tested
//  in isolation from any repository implementation.
//

import Foundation

extension Provider {
    /// Returns `true` when the provider satisfies every active filter
    /// and (if non-empty) the search term in `query`.
    ///
    /// Filter semantics:
    /// - `specialtyIDs`: a provider with `specialty == nil` (e.g. a
    ///   pharmacy or laboratory) is excluded from any specialty
    ///   filter, since it has no medical specialty to match on.
    /// - `providerTypes`: a provider with `type == nil` (a solo
    ///   practitioner) is excluded when the user filters by type,
    ///   because the catch-all "individual" bucket has no UI yet.
    func matches(_ query: ProviderQuery) -> Bool {
        if !query.countryIDs.isEmpty,
           !query.countryIDs.contains(country.id) {
            return false
        }
        if !query.cityIDs.isEmpty,
           !query.cityIDs.contains(city.id) {
            return false
        }
        if !query.specialtyIDs.isEmpty {
            guard let specialty, query.specialtyIDs.contains(specialty.id) else {
                return false
            }
        }
        if !query.providerTypes.isEmpty {
            guard let type, query.providerTypes.contains(type) else {
                return false
            }
        }

        let trimmed = query.searchText
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
        guard !trimmed.isEmpty else { return true }

        var haystacks: [String] = [
            name,
            city.name,
            city.localizedName,
            country.name,
            country.localizedName
        ]
        if let specialty {
            haystacks.append(specialty.name)
            haystacks.append(specialty.localizedName)
        }
        if let type {
            haystacks.append(type.displayName)
        }
        return haystacks.contains { $0.lowercased().contains(trimmed) }
    }
}
