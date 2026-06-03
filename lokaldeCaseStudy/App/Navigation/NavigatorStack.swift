//
//  NavigatorStack.swift
//  lokaldeCaseStudy
//
//  Wraps the root view in a NavigationStack and binds the shared
//  Coordinator to its `path`, `sheet` and `fullScreenCover`.
//

import SwiftUI

struct NavigatorStack<Content: View>: View {
    @State private var coordinator: Coordinator = Coordinator()

    private let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            content()
                .navigationDestination(for: AppDestination.self) { destination in
                    view(for: destination)
                }
        }
        .sheet(item: $coordinator.sheet) { destination in
            view(for: destination)
        }
        .fullScreenCover(item: $coordinator.fullScreen) { destination in
            view(for: destination)
        }
        .environment(coordinator)
    }
}
