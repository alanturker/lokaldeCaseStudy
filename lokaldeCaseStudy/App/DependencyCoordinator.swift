//
//  DependencyCoordinator.swift
//  lokaldeCaseStudy
//
//  Central place where concrete implementations of domain protocols
//  are created. Held as `static let` so the entire app shares a
//  single instance and a future remote repository (with caches,
//  URLSession, etc.) is not re-allocated per screen.
//
//  Swapping the mock for a real implementation later only requires
//  changing the right-hand side here.
//

import Foundation

enum DependencyCoordinator {
    static let providerRepository: ProviderRepositoryType = MockProviderRepository()
}
