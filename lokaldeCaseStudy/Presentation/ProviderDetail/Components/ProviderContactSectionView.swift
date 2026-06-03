//
//  ProviderContactSectionView.swift
//  lokaldeCaseStudy
//
//  Each contact row is rendered only when the underlying value is
//  non-nil and non-empty. Rows are buttons that open the appropriate
//  system handler (tel://, mailto:, maps.apple.com, https://). If no
//  contact channels are available the entire section falls back to
//  a polite placeholder so the user never sees a half-empty card.
//

import SwiftUI

struct ProviderContactSectionView: View {
    let contact: ProviderContact

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.l) {
            HStack(spacing: DesignTokens.Spacing.s) {
                Image(systemName: "bubble.left.and.bubble.right.fill")
                    .font(.subheadline)
                    .foregroundStyle(Color.accentColor)
                Text("detail.section.contact".localized)
                    .font(.headline)
            }
            .padding(.horizontal, DesignTokens.Spacing.xs)

            if contact.isEmpty {
                Text("detail.contact.empty".localized)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(DesignTokens.Spacing.xl)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .cardBackground()
            } else {
                VStack(spacing: DesignTokens.Spacing.m) {
                    if let phone = contact.phone, !phone.isEmpty {
                        ContactRowView(
                            icon: "phone.fill",
                            tint: .green,
                            label: "detail.contact.phone".localized,
                            value: phone,
                            url: ContactURLBuilder.phone(from: phone)
                        )
                    }
                    if let email = contact.email, !email.isEmpty {
                        ContactRowView(
                            icon: "envelope.fill",
                            tint: .blue,
                            label: "detail.contact.email".localized,
                            value: email,
                            url: ContactURLBuilder.email(email)
                        )
                    }
                    if let website = contact.website, !website.isEmpty {
                        ContactRowView(
                            icon: "globe",
                            tint: .indigo,
                            label: "detail.contact.website".localized,
                            value: website,
                            url: ContactURLBuilder.website(website)
                        )
                    }
                    if let address = contact.address, !address.isEmpty {
                        ContactRowView(
                            icon: "mappin.circle.fill",
                            tint: .orange,
                            label: "detail.contact.address".localized,
                            value: address,
                            url: ContactURLBuilder.map(for: address)
                        )
                    }
                }
            }
        }
        .padding(.horizontal, DesignTokens.Spacing.xxl)
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 24) {
            ProviderContactSectionView(contact: MockProviders.all[0].contact)
            ProviderContactSectionView(contact: MockProviders.all[19].contact)
        }
        .padding(.vertical)
    }
    .background(Color(.systemGroupedBackground))
}
