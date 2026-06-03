//
//  ProviderListItemView.swift
//  lokaldeCaseStudy
//
//  Card-style row for the provider list. Combines the avatar, a
//  colored specialty icon, the provider name + location, rating and
//  a small ProviderType badge so every row reads as a single
//  scannable unit.
//

import SwiftUI

struct ProviderListItemView: View {
    let provider: Provider

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            HStack(alignment: .top, spacing: DesignTokens.Spacing.l) {
                avatarBlock

                VStack(alignment: .leading, spacing: DesignTokens.Spacing.s) {
                    Text(provider.name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .lineLimit(2)

                    specialtyRow
                    locationRow

                    // Show the type badge only when the specialty row is
                    // already explaining the medical specialty; otherwise
                    // the category row is already the type label and a
                    // second badge would just repeat it.
                    if provider.specialty != nil, let type = provider.type {
                        typeBadge(type: type)
                            .padding(.top, DesignTokens.Spacing.xxs)
                    }
                }

                Spacer(minLength: DesignTokens.Spacing.m)

                VStack(alignment: .trailing) {
                    RatingView(
                        rating: provider.rating,
                        reviewCount: provider.reviewCount
                    )
                    .offset(x: 12)
                }
            }

            Image(systemName: "chevron.right")
                .font(.callout)
                .foregroundStyle(.tertiary)
                .frame(width: 12)
                .accessibilityHidden(true)
        }
        .padding(DesignTokens.Spacing.xl)
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardBackground(
            cornerRadius: DesignTokens.Radius.cardLarge,
            strokeOpacity: DesignTokens.Opacity.cardStroke
        )
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }

    // MARK: - Avatar block with category halo
    private var avatarBlock: some View {
        ZStack(alignment: .bottomTrailing) {
            AvatarView(
                imageURL: provider.imageURL,
                initials: provider.initials,
                size: DesignTokens.AvatarSize.row
            )

            Image(systemName: categoryIconName)
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(.white)
                .padding(5)
                .background(
                    Circle().fill(Color.accentColor)
                )
                .overlay(
                    Circle()
                        .stroke(Color(.secondarySystemGroupedBackground), lineWidth: 2)
                )
                .offset(x: 2, y: 2)
                .accessibilityHidden(true)
        }
        .accessibilityHidden(true)
    }

    // MARK: - Category row
    /// Shows the medical specialty for doctors / clinics, and falls
    /// back to the facility type label for pharmacies / laboratories.
    /// One of the two is always present in the data layer.
    private var specialtyRow: some View {
        HStack(spacing: DesignTokens.Spacing.xs) {
            Image(systemName: categoryIconName)
                .font(.caption2)
                .foregroundStyle(Color.accentColor)
            Text(categoryLabel)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
    }

    private var categoryIconName: String {
        if let specialty = provider.specialty {
            return specialty.systemImageName
        }
        if let type = provider.type {
            return type.systemImageName
        }
        return "stethoscope"
    }

    private var categoryLabel: String {
        if let specialty = provider.specialty {
            return specialty.localizedName
        }
        if let type = provider.type {
            return type.displayName
        }
        return "provider_list.category.unknown".localized
    }

    // MARK: - Location row
    private var locationRow: some View {
        HStack(spacing: DesignTokens.Spacing.xs) {
            Image(systemName: "mappin.and.ellipse")
                .font(.caption2)
                .foregroundStyle(.tertiary)
            Text(verbatim: "\(provider.city.localizedName), \(provider.country.localizedName)")
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
    }

    // MARK: - Provider type badge
    private func typeBadge(type: ProviderType) -> some View {
        HStack(spacing: DesignTokens.Spacing.xs) {
            Image(systemName: type.systemImageName)
                .font(.system(size: 10, weight: .semibold))
            Text(type.displayName)
                .font(.caption2)
                .fontWeight(.semibold)
        }
        .pillBadge(
            tint: type.tint,
            horizontalPadding: DesignTokens.Spacing.m,
            verticalPadding: DesignTokens.Spacing.xs
        )
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 12) {
            ProviderListItemView(provider: MockProviders.all[0])
            ProviderListItemView(provider: MockProviders.all[1])
            ProviderListItemView(provider: MockProviders.all[19])
            ProviderListItemView(provider: MockProviders.all[25])
        }
        .padding()
    }
    .background(Color(.systemGroupedBackground))
}
