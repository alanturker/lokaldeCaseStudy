//
//  ProviderListToolbarView.swift
//  lokaldeCaseStudy
//
//  Dynamic toolbar for the providers list. When filters are active a
//  "reset" button appears next to the filter button. The screen owns
//  the confirmation alert state and supplies both callbacks.
//

import SwiftUI

struct ProviderListToolbarView: ToolbarContent {
    let hasActiveFilters: Bool
    let onFilterTap: () -> Void
    let onResetTap: () -> Void

    var body: some ToolbarContent {
        ToolbarItemGroup(placement: .topBarTrailing) {
            if hasActiveFilters {
                Button(action: onResetTap) {
                    Image(systemName: "arrow.uturn.backward.circle")
                }
                .accessibilityLabel("provider_list.toolbar.reset_a11y".localized)
            }

            Button(action: onFilterTap) {
                Image(systemName: hasActiveFilters
                      ? "line.3.horizontal.decrease.circle.fill"
                      : "line.3.horizontal.decrease.circle")
            }
            .accessibilityLabel("provider_list.toolbar.filter_a11y".localized)
        }
    }
}
