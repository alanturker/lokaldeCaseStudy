//
//  ContactRowView.swift
//  lokaldeCaseStudy
//
//  Single tappable row used by `ProviderContactSectionView` to render
//  one contact channel (phone, email, website, address). Opens the
//  appropriate system handler via `@Environment(\.openURL)` and
//  disables itself when no URL can be built so the user never lands
//  on a broken link.
//

import SwiftUI

struct ContactRowView: View {
    let icon: String
    let tint: Color
    let label: String
    let value: String
    let url: URL?

    @Environment(\.openURL) private var openURL

    var body: some View {
        Button(action: openIfPossible) {
            HStack(spacing: DesignTokens.Spacing.l) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: DesignTokens.IconTile.size, height: DesignTokens.IconTile.size)
                    .background(
                        RoundedRectangle(cornerRadius: DesignTokens.Radius.icon, style: .continuous)
                            .fill(tint)
                    )

                VStack(alignment: .leading, spacing: DesignTokens.Spacing.xxs) {
                    Text(label)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(value)
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }

                Spacer(minLength: DesignTokens.Spacing.m)

                if url != nil {
                    Image(systemName: "arrow.up.right.square")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                        .accessibilityHidden(true)
                }
            }
            .padding(DesignTokens.Spacing.l)
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardBackground()
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(url == nil)
    }

    private func openIfPossible() {
        guard let url else { return }
        openURL(url)
    }
}

#Preview {
    VStack(spacing: 12) {
        ContactRowView(
            icon: "phone.fill",
            tint: .green,
            label: "Phone",
            value: "+90 212 555 0101",
            url: URL(string: "tel://+902125550101")
        )
        ContactRowView(
            icon: "envelope.fill",
            tint: .blue,
            label: "Email",
            value: "user@example.com",
            url: nil
        )
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
