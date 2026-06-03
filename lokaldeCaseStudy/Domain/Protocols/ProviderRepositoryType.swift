//
//  ProviderRepositoryType.swift
//  lokaldeCaseStudy
//
//  Repository facade for everything provider-related. Presentation
//  depends only on this protocol; concrete implementations (mock,
//  remote, etc.) live in the Data layer.
//

import Foundation

protocol ProviderRepositoryType {
    func fetchProviders(query: ProviderQuery) async throws -> [Provider]
    func fetchProvider(id: String) async throws -> Provider?

    /// Bundles every reference list the UI needs in a single round
    /// trip. Preferred over the individual `fetchCountries` /
    /// `fetchCities` / `fetchSpecialties` calls — those exist for
    /// callers that genuinely need a single category.
    func fetchLookups() async throws -> LookupBundle
}
