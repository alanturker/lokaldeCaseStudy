//
//  MockProviderRepositoryTests.swift
//  lokaldeCaseStudyTests
//

import Testing
@testable import lokaldeCaseStudy

@Suite("MockProviderRepository")
struct MockProviderRepositoryTests {

    private let repo = MockProviderRepository(latency: 0, failureProbability: 0)

    @Test("fetchProviders applies country filter")
    func fetchProviders_filtersByCountry() async throws {
        let query = ProviderQuery(countryIDs: ["tr"])
        let result = try await repo.fetchProviders(query: query)
        #expect(!result.isEmpty)
        #expect(result.allSatisfy { $0.country.id == "tr" })
    }

    @Test("fetchProvider returns the matching id")
    func fetchProvider_byID() async throws {
        let target = MockProviders.all[0]
        let fetched = try await repo.fetchProvider(id: target.id)
        #expect(fetched?.id == target.id)
    }

    @Test("fetchProvider returns nil for unknown id")
    func fetchProvider_unknown() async throws {
        let fetched = try await repo.fetchProvider(id: "does-not-exist")
        #expect(fetched == nil)
    }

    @Test("fetchLookups returns all reference lists")
    func fetchLookups() async throws {
        let lookups = try await repo.fetchLookups()
        #expect(!lookups.countries.isEmpty)
        #expect(!lookups.cities.isEmpty)
        #expect(!lookups.specialties.isEmpty)
    }

    @Test("Highest rating sort places the top rating first")
    func sort_ratingHigh() async throws {
        let result = try await repo.fetchProviders(query: ProviderQuery(sort: .ratingHigh))
        let ratings = result.compactMap(\.rating)
        let sorted = ratings.sorted(by: >)
        #expect(ratings == sorted)
    }

    @Test("Most reviews sort places the highest review count first")
    func sort_mostReviews() async throws {
        let result = try await repo.fetchProviders(query: ProviderQuery(sort: .mostReviews))
        let counts = result.compactMap(\.reviewCount)
        let sorted = counts.sorted(by: >)
        #expect(counts == sorted)
    }

    @Test("Alphabetical sort is case-insensitive")
    func sort_alphabetical() async throws {
        let result = try await repo.fetchProviders(query: ProviderQuery(sort: .alphabetical))
        let names = result.map(\.name)
        let sorted = names.sorted { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending }
        #expect(names == sorted)
    }

    @Test("Recommended sort preserves repository order")
    func sort_recommended() async throws {
        let result = try await repo.fetchProviders(query: ProviderQuery(sort: .recommended))
        #expect(result.map(\.id) == MockProviders.all.map(\.id))
    }

    @Test("failureProbability == 1 always throws")
    func failureProbability_alwaysThrows() async {
        let throwing = MockProviderRepository(latency: 0, failureProbability: 1)
        await #expect(throws: ProviderRepositoryError.self) {
            _ = try await throwing.fetchProviders(query: ProviderQuery())
        }
    }

    @Test("Highest rating sort pushes nil-rated providers to the bottom")
    func sort_ratingHigh_nilLast() async throws {
        let result = try await repo.fetchProviders(query: ProviderQuery(sort: .ratingHigh))

        // Find the index of the first provider with a nil rating.
        if let firstNilIndex = result.firstIndex(where: { $0.rating == nil }) {
            // Every provider after it must also have a nil rating.
            let tail = result.suffix(from: firstNilIndex)
            #expect(tail.allSatisfy { $0.rating == nil })
        }
    }

    @Test("Most reviews sort pushes nil-review providers to the bottom")
    func sort_mostReviews_nilLast() async throws {
        let result = try await repo.fetchProviders(query: ProviderQuery(sort: .mostReviews))

        if let firstNilIndex = result.firstIndex(where: { $0.reviewCount == nil }) {
            let tail = result.suffix(from: firstNilIndex)
            #expect(tail.allSatisfy { $0.reviewCount == nil })
        }
    }

    @Test("Specialty filter excludes providers with no specialty")
    func specialtyFilter_excludesNilSpecialty() async throws {
        // Pharmacies and laboratories carry no specialty.
        let query = ProviderQuery(specialtyIDs: ["cardiology"])
        let result = try await repo.fetchProviders(query: query)

        #expect(!result.isEmpty)
        #expect(result.allSatisfy { $0.specialty?.id == "cardiology" })
        #expect(result.allSatisfy { $0.type != .pharmacy && $0.type != .laboratory })
    }
}
