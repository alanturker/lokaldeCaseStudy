//
//  MockProviderRepository.swift
//  lokaldeCaseStudy
//
//  In-memory implementation of ProviderRepositoryType. An artificial
//  latency makes loading states visible at runtime; an optional error
//  injection rate exercises the error path without any UI plumbing.
//

import Foundation

enum ProviderRepositoryError: LocalizedError {
    case randomFailure

    var errorDescription: String? {
        switch self {
        case .randomFailure:
            return "repository.error.random_failure".localized
        }
    }
}

struct MockProviderRepository: ProviderRepositoryType {
    /// Artificial delay (in seconds) applied to every async call so
    /// that the UI surfaces its loading state long enough to evaluate.
    private let latency: TimeInterval

    /// Probability of throwing `ProviderRepositoryError.randomFailure`
    /// on each call. Defaults to 0 (deterministic) but can be raised
    /// at the call site to demonstrate error handling.
    private let failureProbability: Double

    init(latency: TimeInterval = 0.5, failureProbability: Double = 0.0) {
        self.latency = latency
        self.failureProbability = failureProbability
    }

    func fetchProviders(query: ProviderQuery) async throws -> [Provider] {
        try await simulateNetwork()
        let filtered = MockProviders.all.filter { $0.matches(query) }
        return sort(filtered, by: query.sort)
    }

    func fetchProvider(id: String) async throws -> Provider? {
        try await simulateNetwork()
        return MockProviders.all.first { $0.id == id }
    }

    func fetchLookups() async throws -> LookupBundle {
        try await simulateNetwork(scale: 0.4)
        return LookupBundle(
            countries: MockCountries.all.sorted { $0.name < $1.name },
            cities: MockCities.all.sorted { $0.name < $1.name },
            specialties: MockSpecialties.all.sorted { $0.name < $1.name }
        )
    }

    // MARK: - Sorting

    /// Applies the chosen sort. Providers with nil rating / reviewCount
    /// are pushed to the bottom of the rating- and review-based sorts
    /// so the top of the list always shows the highest-signal results.
    private func sort(_ providers: [Provider], by option: SortOption) -> [Provider] {
        switch option {
        case .recommended:
            return providers
        case .ratingHigh:
            return providers.sortedDescending(by: \.rating)
        case .mostReviews:
            return providers.sortedDescending(by: \.reviewCount)
        case .alphabetical:
            return providers.sorted {
                $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
            }
        }
    }

    private func simulateNetwork(scale: Double = 1.0) async throws {
        let nanoseconds = UInt64(latency * scale * 1_000_000_000)
        try await Task.sleep(nanoseconds: nanoseconds)

        if failureProbability > 0, Double.random(in: 0...1) < failureProbability {
            throw ProviderRepositoryError.randomFailure
        }
    }
}

// MARK: - Sorting helper

private extension Array where Element == Provider {
    /// Sorts the receiver by the supplied optional `Comparable` key
    /// path in descending order. Nil values are pushed to the bottom;
    /// ties (and nil-vs-nil) fall back to alphabetical name order.
    func sortedDescending<Value: Comparable>(
        by keyPath: KeyPath<Element, Value?>
    ) -> [Element] {
        sorted { lhs, rhs in
            switch (lhs[keyPath: keyPath], rhs[keyPath: keyPath]) {
            case let (l?, r?) where l != r:
                return l > r
            case (nil, _?):
                return false
            case (_?, nil):
                return true
            default:
                return lhs.name.localizedCaseInsensitiveCompare(rhs.name) == .orderedAscending
            }
        }
    }
}
