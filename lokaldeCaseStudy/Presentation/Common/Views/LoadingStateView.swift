//
//  LoadingStateView.swift
//  lokaldeCaseStudy
//

import SwiftUI

struct LoadingStateView: View {
    let message: String

    init(message: String = "common.loading".localized) {
        self.message = message
    }

    var body: some View {
        VStack(spacing: 16) {
            ProgressView()
                .controlSize(.large)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    LoadingStateView()
}
