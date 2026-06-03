//
//  SelectableRowViewModifier.swift
//  lokaldeCaseStudy
//
//  Adds a leading selection indicator (filled vs empty circle) to
//  any row and routes a tap on the entire row through the supplied
//  toggle closure. Modeled after Hermod's SelectModeViewModifier
//  but always-on, since the filter sheet is intrinsically a
//  multi-select surface (no separate edit mode).
//

import SwiftUI

struct SelectableRowViewModifier: ViewModifier {
    private let isSelected: Bool
    private let onToggle: () -> Void

    init(isSelected: Bool, onToggle: @escaping () -> Void) {
        self.isSelected = isSelected
        self.onToggle = onToggle
    }

    func body(content: Content) -> some View {
        HStack(spacing: 12) {
            indicator

            content

            Spacer(minLength: 0)
        }
        .contentShape(Rectangle())
        .onTapGesture { onToggle() }
        .animation(.easeInOut(duration: 0.15), value: isSelected)
    }

    private var indicator: some View {
        Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
            .font(.system(size: 22, weight: .regular))
            .foregroundStyle(isSelected ? Color.accentColor : Color.secondary)
            .accessibilityLabel(
                isSelected
                    ? "selectable.a11y.selected".localized
                    : "selectable.a11y.unselected".localized
            )
    }
}

extension View {
    /// Renders the receiver as a selectable row with a leading
    /// indicator. A tap anywhere on the row toggles selection.
    func selectable(
        isSelected: Bool,
        onToggle: @escaping () -> Void
    ) -> some View {
        modifier(
            SelectableRowViewModifier(
                isSelected: isSelected,
                onToggle: onToggle
            )
        )
    }
}

#Preview {
    VStack(spacing: 0) {
        Text("Istanbul")
            .selectable(isSelected: true, onToggle: {})
            .padding()
        Divider()
        Text("Ankara")
            .selectable(isSelected: false, onToggle: {})
            .padding()
    }
}
