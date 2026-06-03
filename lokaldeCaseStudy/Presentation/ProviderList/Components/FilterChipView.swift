//
//  FilterChipView.swift
//  lokaldeCaseStudy
//
//  Compact capsule that renders a single FilterChip with its kind
//  icon, label and a remove (X) button. Used by the filter chip bar
//  above the provider list.
//

import SwiftUI

struct FilterChipView: View {
    let chip: FilterChip
    let onRemove: () -> Void

    var body: some View {
        HStack(spacing: DesignTokens.Spacing.xs) {
            Image(systemName: chip.kind.systemImageName)
                .font(.caption2)
                .fontWeight(.semibold)

            Text(chip.label)
                .font(.caption)
                .fontWeight(.semibold)

            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.caption2)
                    .fontWeight(.semibold)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("chip.remove_a11y".localized(chip.label))
        }
        .pillBadge()
    }
}

#Preview {
    VStack(spacing: 8) {
        FilterChipView(
            chip: .init(kind: .country, valueID: "tr", label: "Turkey"),
            onRemove: {}
        )
        FilterChipView(
            chip: .init(kind: .city, valueID: "ist", label: "Istanbul"),
            onRemove: {}
        )
        FilterChipView(
            chip: .init(kind: .specialty, valueID: "cardiology", label: "Cardiology"),
            onRemove: {}
        )
        FilterChipView(
            chip: .init(kind: .providerType, valueID: "hospital", label: "Hospital"),
            onRemove: {}
        )
    }
    .padding()
}
