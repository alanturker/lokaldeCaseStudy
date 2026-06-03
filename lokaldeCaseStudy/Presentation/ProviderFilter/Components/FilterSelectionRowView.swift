//
//  FilterSelectionRowView.swift
//  lokaldeCaseStudy
//
//  Card-style tappable row that summarises the current state of a
//  multi-select filter. Tapping it opens the MultiSelectSheet bound
//  to the same selection.
//

import SwiftUI

struct FilterSelectionRowView: View {
    let icon: String
    let title: String
    let summary: String
    let isActive: Bool
    let isDisabled: Bool
    let disabledHint: String?
    let onTap: () -> Void

    init(
        icon: String,
        title: String,
        summary: String,
        isActive: Bool,
        isDisabled: Bool = false,
        disabledHint: String? = nil,
        onTap: @escaping () -> Void
    ) {
        self.icon = icon
        self.title = title
        self.summary = summary
        self.isActive = isActive
        self.isDisabled = isDisabled
        self.disabledHint = disabledHint
        self.onTap = onTap
    }

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: DesignTokens.Spacing.l) {
                IconTileView(
                    systemImageName: icon,
                    tint: isActive ? .accentColor : .secondary
                )

                VStack(alignment: .leading, spacing: DesignTokens.Spacing.xxs) {
                    Text(title)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.primary)
                    Text(displayedSummary)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }

                Spacer(minLength: DesignTokens.Spacing.m)

                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
            .padding(.vertical, DesignTokens.Spacing.l)
            .padding(.horizontal, DesignTokens.Spacing.xl)
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardBackground()
            .contentShape(Rectangle())
            .opacity(isDisabled ? 0.5 : 1.0)
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
    }

    private var displayedSummary: String {
        if isDisabled, let disabledHint { return disabledHint }
        return summary
    }
}

#Preview {
    VStack(spacing: 12) {
        FilterSelectionRowView(
            icon: "globe",
            title: "Countries",
            summary: "Turkey, Germany +1",
            isActive: true,
            onTap: {}
        )
        FilterSelectionRowView(
            icon: "building.2.fill",
            title: "Cities",
            summary: "Any",
            isActive: false,
            isDisabled: true,
            disabledHint: "Select a country first",
            onTap: {}
        )
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
