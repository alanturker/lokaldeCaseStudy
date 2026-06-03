//
//  SectionContainerView.swift
//  lokaldeCaseStudy
//
//  Lightweight, reusable section wrapper: an uppercased caption
//  title sitting above a free-form content block. Used by screens
//  that build custom sectioned layouts outside of `Form` / `List`.
//

import SwiftUI

struct SectionContainerView<Content: View>: View {
    private let title: String
    private let content: () -> Content

    init(
        title: String,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title.uppercased())
                .font(.caption2)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)

            content()
        }
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 24) {
        SectionContainerView(title: "Location") {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
                .frame(height: 60)
        }

        SectionContainerView(title: "Sort by") {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(.secondarySystemGroupedBackground))
                .frame(height: 60)
        }
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}
