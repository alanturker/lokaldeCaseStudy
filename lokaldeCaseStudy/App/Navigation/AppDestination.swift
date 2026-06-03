//
//  AppDestination.swift
//  lokaldeCaseStudy
//
//  Typed routes that the NavigationCoordinator can push or present.
//  Equality and hashing intentionally use the stable `id` so SwiftUI
//  can diff sheets/destinations even when associated values carry
//  closures that are not themselves Equatable.
//

import Foundation

enum AppDestination: Destination {
    case providerDetail(providerID: String)
    case providerFilter(
        initialQuery: ProviderQuery,
        onApply: (ProviderQuery) -> Void
    )

    var id: String {
        switch self {
        case .providerDetail(let providerID):
            return "provider-detail-\(providerID)"
        case .providerFilter:
            return "provider-filter"
        }
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: AppDestination, rhs: AppDestination) -> Bool {
        lhs.id == rhs.id
    }
}
