//
//  IconTileView.swift
//  lokaldeCaseStudy
//
//  Square tinted tile used as the leading icon for filter rows,
//  multi-select rows and the sort row. Replaces the inline tile
//  pattern that was previously duplicated in each component.
//

import SwiftUI

struct IconTileView: View {
    let systemImageName: String
    let tint: Color
    let size: CGFloat
    let cornerRadius: CGFloat

    init(
        systemImageName: String,
        tint: Color = .accentColor,
        size: CGFloat = DesignTokens.IconTile.size,
        cornerRadius: CGFloat = DesignTokens.Radius.icon
    ) {
        self.systemImageName = systemImageName
        self.tint = tint
        self.size = size
        self.cornerRadius = cornerRadius
    }

    var body: some View {
        Image(systemName: systemImageName)
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(tint)
            .frame(width: size, height: size)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(tint.opacity(DesignTokens.Opacity.badgeFill))
            )
    }
}

#Preview {
    HStack(spacing: 12) {
        IconTileView(systemImageName: "globe")
        IconTileView(systemImageName: "stethoscope", tint: .teal)
        IconTileView(systemImageName: "cross.case.fill", tint: .blue, size: DesignTokens.IconTile.sizeSmall)
    }
    .padding()
}
