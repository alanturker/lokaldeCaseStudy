//
//  MultiSelectItemView.swift
//  lokaldeCaseStudy
//
//  A single row inside the MultiSelectSheet. Kept generic and
//  presentational: receives item, label/icon/tint closures and the
//  current selection state, and uses the .selectable view modifier
//  to render the leading indicator + tap behaviour.
//

import SwiftUI

struct MultiSelectItemView<Item: Identifiable & Hashable>: View where Item.ID == String {
    // MARK: - Properties
    let item: Item
    let isSelected: Bool
    let labelForItem: (Item) -> String
    let iconForItem: ((Item) -> String)?
    let tintForItem: ((Item) -> Color)?
    let onToggle: () -> Void

    // MARK: - Body
    var body: some View {
        HStack(spacing: DesignTokens.Spacing.l) {
            if let iconForItem {
                IconTileView(
                    systemImageName: iconForItem(item),
                    tint: tint,
                    size: DesignTokens.IconTile.sizeSmall,
                    cornerRadius: DesignTokens.Radius.iconSmall
                )
            }

            Text(labelForItem(item))
                .font(.body)
                .foregroundStyle(.primary)
        }
        .padding(.vertical, DesignTokens.Spacing.m + 2)
        .padding(.horizontal, DesignTokens.Spacing.l)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardBackground(cornerRadius: DesignTokens.Radius.card - 2)
        .selectable(isSelected: isSelected, onToggle: onToggle)
    }

    private var tint: Color {
        tintForItem?(item) ?? Color.accentColor
    }
}

#Preview {
    struct PreviewItem: Identifiable, Hashable {
        let id: String
        let name: String
    }
    let items = [
        PreviewItem(id: "tr", name: "Turkey"),
        PreviewItem(id: "de", name: "Germany")
    ]

    return VStack(spacing: 12) {
        MultiSelectItemView(
            item: items[0],
            isSelected: true,
            labelForItem: \.name,
            iconForItem: { _ in "globe" },
            tintForItem: nil,
            onToggle: {}
        )
        MultiSelectItemView(
            item: items[1],
            isSelected: false,
            labelForItem: \.name,
            iconForItem: { _ in "globe" },
            tintForItem: nil,
            onToggle: {}
        )
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
