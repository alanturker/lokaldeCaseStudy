//
//  ErrorStateView.swift
//  lokaldeCaseStudy
//

import SwiftUI

struct ErrorStateView: View {
    let message: String
    let retryAction: (() -> Void)?

    init(message: String, retryAction: (() -> Void)? = nil) {
        self.message = message
        self.retryAction = retryAction
    }

    var body: some View {
        VStack(spacing: DesignTokens.Spacing.xxl) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 44, weight: .regular))
                .foregroundStyle(.orange)

            Text("common.something_went_wrong".localized)
                .font(.title3)
                .fontWeight(.semibold)

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            if let retryAction {
                Button("common.try_again".localized, action: retryAction)
                    .buttonStyle(.borderedProminent)
                    .padding(.top, DesignTokens.Spacing.m)
            }
        }
        .padding(.horizontal, 32)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ErrorStateView(
        message: "Could not load providers. Check your connection and try again.",
        retryAction: {}
    )
}
