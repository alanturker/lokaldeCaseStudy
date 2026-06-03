//
//  ProviderListEmptyView.swift
//  lokaldeCaseStudy
//
//  Differentiates between "no providers exist" and "filters/search
//  matched nothing", because each case calls for a different
//  remediation path for the user.
//

import SwiftUI

struct ProviderListEmptyView: View {
    let query: ProviderQuery
    let onClearFilters: () -> Void

    var body: some View {
        if query.isPristine {
            EmptyStateView(
                systemImageName: "person.crop.circle.badge.questionmark",
                title: "provider_list.empty.no_providers.title".localized,
                message: "provider_list.empty.no_providers.message".localized
            )
        } else {
            EmptyStateView(
                systemImageName: "magnifyingglass",
                title: "provider_list.empty.no_matches.title".localized,
                message: emptyMessage,
                actionTitle: query.hasActiveFilters ? "provider_list.action.clear_filters".localized : nil,
                action: query.hasActiveFilters ? onClearFilters : nil
            )
        }
    }

    private var emptyMessage: String {
        if query.hasActiveSearch && query.hasActiveFilters {
            return "provider_list.empty.message.search_and_filter".localized
        }
        if query.hasActiveSearch {
            return "provider_list.empty.message.search".localized
        }
        return "provider_list.empty.message.filter".localized
    }
}

#Preview {
    ProviderListEmptyView(
        query: ProviderQuery(searchText: "xyz", countryIDs: ["tr"]),
        onClearFilters: { }
    )
}
