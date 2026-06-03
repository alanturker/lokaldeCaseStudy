//
//  SortMenuView.swift
//  lokaldeCaseStudy
//
//  Reusable sort selector built on `Menu`. The menu items always
//  list every SortOption with a checkmark next to the active one;
//  the trigger label switches between a compact capsule (list
//  header) and a full-width section row (filter sheet) based on
//  `labelType`.
//

import SwiftUI

struct SortMenuView: View {
    // MARK: - Properties
    let selected: SortOption
    let labelType: SortOrderLabelType
    let onSelect: (SortOption) -> Void

    // MARK: - Body
    var body: some View {
        Menu {
            ForEach(SortOption.allCases) { option in
                Button {
                    onSelect(option)
                } label: {
                    Label(option.displayName, systemImage: option.systemImageName)
                    if selected == option {
                        Image(systemName: "checkmark")
                    }
                }
            }
        } label: {
            triggerLabel
        }
        .buttonStyle(.plain)
    }

    // MARK: - Trigger label dispatch
    @ViewBuilder
    private var triggerLabel: some View {
        switch labelType {
        case .listScreen:   listLabel
        case .filterScreen: filterLabel
        }
    }

    // MARK: - Compact capsule (list header)
    private var listLabel: some View {
        HStack(spacing: DesignTokens.Spacing.xs) {
            Image(systemName: selected.systemImageName)
                .font(.caption2)
            Text(selected.displayName)
                .font(.footnote)
                .fontWeight(.semibold)
            Image(systemName: "chevron.up.chevron.down")
                .font(.caption2)
        }
        .pillBadge(
            horizontalPadding: DesignTokens.Spacing.l - 2,
            verticalPadding: DesignTokens.Spacing.s,
            fillOpacity: DesignTokens.Opacity.ratingBadge
        )
    }

    // MARK: - Full-width section row (filter sheet)
    private var filterLabel: some View {
        HStack(spacing: DesignTokens.Spacing.l) {
            IconTileView(systemImageName: selected.systemImageName)

            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xxs) {
                Text("sort.label.order".localized)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
                Text(selected.displayName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: DesignTokens.Spacing.m)

            Image(systemName: "chevron.up.chevron.down")
                .font(.caption)
                .foregroundStyle(.tertiary)
                .accessibilityHidden(true)
        }
        .padding(.vertical, DesignTokens.Spacing.l)
        .padding(.horizontal, DesignTokens.Spacing.xl)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardBackground()
        .contentShape(Rectangle())
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 24) {
        SortMenuView(
            selected: .ratingHigh,
            labelType: .listScreen,
            onSelect: { _ in }
        )

        SortMenuView(
            selected: .alphabetical,
            labelType: .filterScreen,
            onSelect: { _ in }
        )
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
