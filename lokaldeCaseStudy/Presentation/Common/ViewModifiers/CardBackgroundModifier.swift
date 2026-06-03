//
//  CardBackgroundModifier.swift
//  lokaldeCaseStudy
//
//  Reusable "card" background: a continuous rounded rectangle filled
//  with the standard secondary grouped background, with an optional
//  hairline stroke. Replaces the same pattern that was previously
//  duplicated across every section / row component.
//

import SwiftUI

struct CardBackgroundModifier: ViewModifier {
    let cornerRadius: CGFloat
    let strokeOpacity: Double

    init(
        cornerRadius: CGFloat = DesignTokens.Radius.card,
        strokeOpacity: Double = 0
    ) {
        self.cornerRadius = cornerRadius
        self.strokeOpacity = strokeOpacity
    }

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )
            .overlay {
                if strokeOpacity > 0 {
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(Color.primary.opacity(strokeOpacity), lineWidth: 1)
                }
            }
    }
}

extension View {
    /// Applies the standard card chrome (rounded background + optional
    /// hairline stroke) used by every section/list-row component.
    func cardBackground(
        cornerRadius: CGFloat = DesignTokens.Radius.card,
        strokeOpacity: Double = 0
    ) -> some View {
        modifier(
            CardBackgroundModifier(
                cornerRadius: cornerRadius,
                strokeOpacity: strokeOpacity
            )
        )
    }
}
