//
//  PillBadgeModifier.swift
//  lokaldeCaseStudy
//
//  Tinted capsule background used by every "badge" surface in the
//  app: filter chips, specialty/type badges, rating block, sort
//  capsule. Centralising it ensures every badge pulls the same
//  padding, fill opacity and foreground tint.
//

import SwiftUI

struct PillBadgeModifier: ViewModifier {
    let tint: Color
    let horizontalPadding: CGFloat
    let verticalPadding: CGFloat
    let fillOpacity: Double

    init(
        tint: Color = .accentColor,
        horizontalPadding: CGFloat = DesignTokens.Spacing.l,
        verticalPadding: CGFloat = DesignTokens.Spacing.s,
        fillOpacity: Double = DesignTokens.Opacity.badgeFill
    ) {
        self.tint = tint
        self.horizontalPadding = horizontalPadding
        self.verticalPadding = verticalPadding
        self.fillOpacity = fillOpacity
    }

    func body(content: Content) -> some View {
        content
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, verticalPadding)
            .foregroundStyle(tint)
            .background(
                Capsule().fill(tint.opacity(fillOpacity))
            )
    }
}

extension View {
    /// Applies the standard tinted-capsule badge chrome used by chips,
    /// specialty/type badges and the sort capsule.
    func pillBadge(
        tint: Color = .accentColor,
        horizontalPadding: CGFloat = DesignTokens.Spacing.l,
        verticalPadding: CGFloat = DesignTokens.Spacing.s,
        fillOpacity: Double = DesignTokens.Opacity.badgeFill
    ) -> some View {
        modifier(
            PillBadgeModifier(
                tint: tint,
                horizontalPadding: horizontalPadding,
                verticalPadding: verticalPadding,
                fillOpacity: fillOpacity
            )
        )
    }
}
