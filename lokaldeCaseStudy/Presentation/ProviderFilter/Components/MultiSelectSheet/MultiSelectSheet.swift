//
//  MultiSelectSheet.swift
//  lokaldeCaseStudy
//
//  Generic sheet that lets the user toggle membership of an
//  Identifiable item set. Search, "Select all / Clear" menu and the
//  surrounding navigation chrome live here; the individual row is
//  rendered by MultiSelectItemView, which is reusable on its own.
//

import SwiftUI

struct MultiSelectSheet<Item: Identifiable & Hashable>: View where Item.ID == String {
    // MARK: - Properties
    let title: String
    let items: [Item]
    let labelForItem: (Item) -> String
    let iconForItem: ((Item) -> String)?
    let tintForItem: ((Item) -> Color)?

    @Binding var selection: Set<String>

    // MARK: - Environment / State
    @Environment(\.dismiss) private var dismiss
    @State private var searchText: String = ""

    // MARK: - Init
    init(
        title: String,
        items: [Item],
        labelForItem: @escaping (Item) -> String,
        iconForItem: ((Item) -> String)? = nil,
        tintForItem: ((Item) -> Color)? = nil,
        selection: Binding<Set<String>>
    ) {
        self.title = title
        self.items = items
        self.labelForItem = labelForItem
        self.iconForItem = iconForItem
        self.tintForItem = tintForItem
        self._selection = selection
    }

    // MARK: - Body
    var body: some View {
        NavigationStack {
            content
                .navigationTitle(title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("common.close".localized) { dismiss() }
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Menu {
                            Button("multi_select.action.select_all".localized) { selectAll() }
                            Button("multi_select.action.clear".localized, role: .destructive) { clearAll() }
                                .disabled(selection.isEmpty)
                        } label: {
                            Image(systemName: "ellipsis.circle")
                        }
                    }
                }
                .searchable(text: $searchText, prompt: Text("multi_select.search_prompt".localized))
        }
    }

    // MARK: - Content
    @ViewBuilder
    private var content: some View {
        if items.isEmpty {
            EmptyStateView(
                systemImageName: "tray",
                title: "multi_select.empty.no_options.title".localized,
                message: "multi_select.empty.no_options.message".localized
            )
        } else if filteredItems.isEmpty {
            EmptyStateView(
                systemImageName: "magnifyingglass",
                title: "multi_select.empty.no_match.title".localized,
                message: "multi_select.empty.no_match.message".localized
            )
        } else {
            List {
                ForEach(filteredItems) { item in
                    MultiSelectItemView(
                        item: item,
                        isSelected: selection.contains(item.id),
                        labelForItem: labelForItem,
                        iconForItem: iconForItem,
                        tintForItem: tintForItem,
                        onToggle: { toggle(item) }
                    )
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
                }
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground))
        }
    }

    // MARK: - Helpers
    private var filteredItems: [Item] {
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !trimmed.isEmpty else { return items }
        return items.filter { labelForItem($0).lowercased().contains(trimmed) }
    }

    private func toggle(_ item: Item) {
        if selection.contains(item.id) {
            selection.remove(item.id)
        } else {
            selection.insert(item.id)
        }
    }

    private func selectAll() {
        selection = Set(items.map(\.id))
    }

    private func clearAll() {
        selection.removeAll()
    }
}

// MARK: - Convenience init for IconRepresentable items

extension MultiSelectSheet where Item: IconRepresentable {
    /// Convenience initializer for items that already advertise an
    /// SF Symbol via `IconRepresentable`. Removes the boilerplate
    /// `iconForItem: { $0.systemImageName }` from every call site.
    init(
        title: String,
        items: [Item],
        labelForItem: @escaping (Item) -> String,
        tintForItem: ((Item) -> Color)? = nil,
        selection: Binding<Set<String>>
    ) {
        self.init(
            title: title,
            items: items,
            labelForItem: labelForItem,
            iconForItem: { $0.systemImageName },
            tintForItem: tintForItem,
            selection: selection
        )
    }
}
