//
//  ProviderListHeaderView.swift
//  lokaldeCaseStudy
//
//  Slim header shown above the provider list with the result count
//  and a tappable sort menu (SortMenuView with the .listScreen label
//  style) so users can change ordering without opening the full
//  filter sheet.
//

import SwiftUI

struct ProviderListHeaderView: View {
    let resultCount: Int
    let sort: SortOption
    let onSelectSort: (SortOption) -> Void

    var body: some View {
        HStack(spacing: 8) {
            Text(resultLabel)
                .font(.footnote)
                .foregroundStyle(.secondary)

            Spacer()

            SortMenuView(
                selected: sort,
                labelType: .listScreen,
                onSelect: onSelectSort
            )
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }

    private var resultLabel: String {
        switch resultCount {
        case 0:  return "provider_list.results.zero".localized
        case 1:  return "provider_list.results.one".localized
        default: return "provider_list.results.many".localized(resultCount)
        }
    }
}

#Preview {
    ProviderListHeaderView(
        resultCount: 12,
        sort: .ratingHigh,
        onSelectSort: { _ in }
    )
    .background(Color(.systemGroupedBackground))
}
