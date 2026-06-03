//
//  RootView.swift
//  lokaldeCaseStudy
//
//  Single entry view that hosts the navigator stack for the Providers flow.
//

import SwiftUI

struct RootView: View {
    var body: some View {
        NavigatorStack {
            ProvidersListScreen(
                providerRepository: DependencyCoordinator.providerRepository
            )
        }
    }
}

#Preview {
    RootView()
}
