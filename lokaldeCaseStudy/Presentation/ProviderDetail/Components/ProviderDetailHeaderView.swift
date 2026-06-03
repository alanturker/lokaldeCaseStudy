//
//  ProviderDetailHeaderView.swift
//  lokaldeCaseStudy
//
//  Hero header for the detail screen. Shows a large avatar with a
//  colored specialty halo, name, specialty + ProviderType badge,
//  location and the detailed rating block.
//

import SwiftUI

struct ProviderDetailHeaderView: View {
    let provider: Provider

    var body: some View {
        VStack(spacing: DesignTokens.Spacing.xxl) {
            avatar

            VStack(spacing: DesignTokens.Spacing.s) {
                Text(provider.name)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)

                HStack(spacing: DesignTokens.Spacing.m) {
                    specialtyBadge
                    if let type = provider.type {
                        providerTypeBadge(type)
                    }
                }

                locationLabel
            }

            ratingBlock
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, DesignTokens.Spacing.huge)
        .padding(.horizontal, DesignTokens.Spacing.xxxl)
        .cardBackground(cornerRadius: DesignTokens.Radius.cardHero)
        .padding(.horizontal, DesignTokens.Spacing.xxl)
    }

    // MARK: - Avatar with category halo
    private var avatar: some View {
        ZStack(alignment: .bottomTrailing) {
            AvatarView(
                imageURL: provider.imageURL,
                initials: provider.initials,
                size: DesignTokens.AvatarSize.hero
            )

            Image(systemName: heroIconName)
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(.white)
                .padding(DesignTokens.Spacing.m)
                .background(
                    Circle().fill(Color.accentColor)
                )
                .overlay(
                    Circle()
                        .stroke(Color(.secondarySystemGroupedBackground), lineWidth: 3)
                )
        }
        .accessibilityHidden(true)
    }

    /// Falls back to the provider type icon when no medical specialty
    /// is present (pharmacies, laboratories), and to a generic symbol
    /// in the unlikely case neither is supplied.
    private var heroIconName: String {
        if let specialty = provider.specialty {
            return specialty.systemImageName
        }
        if let type = provider.type {
            return type.systemImageName
        }
        return "stethoscope"
    }

    // MARK: - Specialty badge
    @ViewBuilder
    private var specialtyBadge: some View {
        if let specialty = provider.specialty {
            HStack(spacing: DesignTokens.Spacing.xs) {
                Image(systemName: specialty.systemImageName)
                    .font(.caption2)
                Text(specialty.localizedName)
                    .font(.caption)
                    .fontWeight(.semibold)
            }
            .pillBadge(
                horizontalPadding: DesignTokens.Spacing.m + 2,
                verticalPadding: DesignTokens.Spacing.xs + 1
            )
        }
    }

    // MARK: - ProviderType badge
    private func providerTypeBadge(_ type: ProviderType) -> some View {
        HStack(spacing: DesignTokens.Spacing.xs) {
            Image(systemName: type.systemImageName)
                .font(.caption2)
            Text(type.displayName)
                .font(.caption)
                .fontWeight(.semibold)
        }
        .pillBadge(
            tint: type.tint,
            horizontalPadding: DesignTokens.Spacing.m + 2,
            verticalPadding: DesignTokens.Spacing.xs + 1
        )
    }

    // MARK: - Location
    private var locationLabel: some View {
        HStack(spacing: DesignTokens.Spacing.xs) {
            Image(systemName: "mappin.and.ellipse")
                .font(.caption)
                .foregroundStyle(.tertiary)
            Text(verbatim: "\(provider.city.localizedName), \(provider.country.localizedName)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    // MARK: - Rating block
    private var ratingBlock: some View {
        RatingView(
            rating: provider.rating,
            reviewCount: provider.reviewCount,
            style: .detailed
        )
        .padding(.horizontal, DesignTokens.Spacing.xxl)
        .padding(.vertical, DesignTokens.Spacing.m + 2)
        .background(
            Capsule().fill(Color.yellow.opacity(DesignTokens.Opacity.ratingBadge))
        )
    }
}

#Preview {
    VStack(spacing: 16) {
        ProviderDetailHeaderView(provider: MockProviders.all[0])
        ProviderDetailHeaderView(provider: MockProviders.all[1])
    }
    .background(Color(.systemGroupedBackground))
}
