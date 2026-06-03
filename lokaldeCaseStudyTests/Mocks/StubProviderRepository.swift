//
//  StubProviderRepository.swift
//  lokaldeCaseStudyTests
//
//  Tiny in-memory stub the VM tests inject. Lets each test pre-load
//  the providers / lookups it expects, capture the last query that
//  was passed in, and trigger an error path on demand.
//

import Foundation
@testable import lokaldeCaseStudy

final class StubProviderRepository: ProviderRepositoryType, @unchecked Sendable {
    var providersResult: [Provider] = []
    var providerForIDResult: Provider?
    var lookupsResult: LookupBundle = .empty

    /// When set, every async call rethrows this error.
    var nextError: Error?

    /// Latest query passed to `fetchProviders`. Useful for asserting
    /// that a VM intent translated into the expected query change.
    private(set) var lastQuery: ProviderQuery?

    /// Invocation counters — handy for "load only when missing"
    /// assertions on `fetchLookups`.
    private(set) var fetchProvidersCallCount = 0
    private(set) var fetchProviderByIDCallCount = 0
    private(set) var fetchLookupsCallCount = 0

    func fetchProviders(query: ProviderQuery) async throws -> [Provider] {
        fetchProvidersCallCount += 1
        lastQuery = query
        if let nextError { throw nextError }
        return providersResult
    }

    func fetchProvider(id: String) async throws -> Provider? {
        fetchProviderByIDCallCount += 1
        if let nextError { throw nextError }
        return providerForIDResult ?? providersResult.first { $0.id == id }
    }

    func fetchLookups() async throws -> LookupBundle {
        fetchLookupsCallCount += 1
        if let nextError { throw nextError }
        return lookupsResult
    }
}
