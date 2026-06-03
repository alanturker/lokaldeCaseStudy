//
//  BaseScreenView.swift
//  lokaldeCaseStudy
//
//  Lightweight container that applies a consistent background and
//  navigation title across every screen. Centralising it keeps
//  individual screens focused on their unique content.
//

import SwiftUI

struct BaseScreenView<Content: View>: View {
    private let navigationTitle: String
    private let displayMode: NavigationBarItem.TitleDisplayMode
    private let content: () -> Content

    init(
        navigationTitle: String,
        displayMode: NavigationBarItem.TitleDisplayMode = .inline,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.navigationTitle = navigationTitle
        self.displayMode = displayMode
        self.content = content
    }

    var body: some View {
        content()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .navigationTitle(navigationTitle)
            .navigationBarTitleDisplayMode(displayMode)
    }
}
