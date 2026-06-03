//
//  NavigatorStack+Viewbuilder.swift
//  lokaldeCaseStudy
//
//  Maps each AppDestination to the concrete screen that should be
//  displayed. Dependencies are resolved from DependencyCoordinator
//  so screens stay agnostic of how their repositories are built.
//

import SwiftUI

extension NavigatorStack {
    @ViewBuilder
    func view(for destination: AppDestination) -> some View {
        let providerRepository = DependencyCoordinator.providerRepository

        switch destination {
        case .providerDetail(let providerID):
            ProviderDetailScreen(
                providerID: providerID,
                providerRepository: providerRepository
            )

        case .providerFilter(let initialQuery, let onApply):
            ProviderFilterScreen(
                initialQuery: initialQuery,
                providerRepository: providerRepository,
                onApply: onApply
            )
        }
    }
}
