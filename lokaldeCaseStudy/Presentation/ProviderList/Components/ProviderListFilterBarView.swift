//
//  ProviderListFilterBarView.swift
//  lokaldeCaseStudy
//
//  Horizontal chip bar that displays the currently active filters.
//  The individual chip lives in FilterChipView; this view is just
//  the scrollable container plus the "Clear all" affordance.
//

import SwiftUI

struct ProviderListFilterBarView: View {
    let chips: [FilterChip]
    let onRemove: (FilterChip) -> Void
    let onClearAll: () -> Void

    var body: some View {
        if chips.isEmpty {
            EmptyView()
        } else {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(chips) { chip in
                        FilterChipView(
                            chip: chip,
                            onRemove: { onRemove(chip) }
                        )
                    }

                    if chips.count > 1 {
                        clearAllButton
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 8)
            }
        }
    }

    private var clearAllButton: some View {
        Button(action: onClearAll) {
            Text("chip.clear_all".localized)
                .font(.caption)
                .fontWeight(.semibold)
                .padding(.horizontal, DesignTokens.Spacing.l)
                .padding(.vertical, DesignTokens.Spacing.s)
                .background(
                    Capsule()
                        .strokeBorder(.secondary, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ProviderListFilterBarView(
        chips: [
            .init(kind: .country, valueID: "tr", label: "Turkey"),
            .init(kind: .country, valueID: "de", label: "Germany"),
            .init(kind: .city, valueID: "ist", label: "Istanbul"),
            .init(kind: .specialty, valueID: "cardiology", label: "Cardiology"),
            .init(kind: .providerType, valueID: "hospital", label: "Hospital")
        ],
        onRemove: { _ in },
        onClearAll: { }
    )
}
