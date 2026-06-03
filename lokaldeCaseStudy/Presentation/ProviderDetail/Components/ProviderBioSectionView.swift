//
//  ProviderBioSectionView.swift
//  lokaldeCaseStudy
//

import SwiftUI

struct ProviderBioSectionView: View {
    let bio: String?

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.l) {
            HStack(spacing: DesignTokens.Spacing.s) {
                Image(systemName: "text.alignleft")
                    .font(.subheadline)
                    .foregroundStyle(Color.accentColor)
                Text("detail.section.about".localized)
                    .font(.headline)
            }
            .padding(.horizontal, DesignTokens.Spacing.xs)

            VStack(alignment: .leading, spacing: 0) {
                if let bio, !bio.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    Text(bio)
                        .font(.body)
                        .foregroundStyle(.primary)
                } else {
                    Text("detail.bio.placeholder".localized)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .italic()
                }
            }
            .padding(DesignTokens.Spacing.xl)
            .frame(maxWidth: .infinity, alignment: .leading)
            .cardBackground()
        }
        .padding(.horizontal, DesignTokens.Spacing.xxl)
    }
}

#Preview {
    VStack(spacing: 16) {
        ProviderBioSectionView(bio: MockProviders.all[0].bio)
        ProviderBioSectionView(bio: nil)
    }
    .background(Color(.systemGroupedBackground))
}
