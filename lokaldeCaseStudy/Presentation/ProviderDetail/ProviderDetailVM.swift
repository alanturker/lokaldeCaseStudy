//
//  ProviderDetailVM.swift
//  lokaldeCaseStudy
//
//  Loads a single provider by id. The detail screen is reached via
//  `AppDestination.providerDetail(providerID:)`, which passes only
//  the id (a value-type stable key) rather than the full provider
//  model — so the VM is responsible for fetching the latest data.
//
//  State model mirrors `ProviderListVM` / `ProviderFilterVM`:
//  orthogonal fields instead of a single `DataState` enum. Once the
//  provider is loaded it stays visible across cancellations and
//  transient errors.
//

import Foundation

@MainActor
@Observable
final class ProviderDetailVM {
    // MARK: - Public state

    private(set) var provider: Provider?

    /// True while a fetch is in flight.
    private(set) var isLoading: Bool = false
    private(set) var errorMessage: String?
    private(set) var hasLoadedOnce: Bool = false

    // MARK: - Dependencies
    private let providerID: String
    private let providerRepository: ProviderRepositoryType

    // MARK: - Init
    init(providerID: String, providerRepository: ProviderRepositoryType) {
        self.providerID = providerID
        self.providerRepository = providerRepository
    }

    // MARK: - Lifecycle

    func load() async {
        isLoading = true
        errorMessage = nil
        do {
            let fetched = try await providerRepository.fetchProvider(id: providerID)
            provider = fetched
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
}
