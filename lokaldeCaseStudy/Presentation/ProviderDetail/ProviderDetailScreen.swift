//
//  ProviderDetailScreen.swift
//  lokaldeCaseStudy
//
//  Detail screen for a single provider. Receives only an id so the
//  data shown here is always re-fetched and never stale relative
//  to a list snapshot.
//

import SwiftUI

struct ProviderDetailScreen: View {
    // MARK: - State
    @State private var vm: ProviderDetailVM
    private let providerID: String

    // MARK: - Init
    init(providerID: String, providerRepository: ProviderRepositoryType) {
        self.providerID = providerID
        self._vm = State(
            initialValue: ProviderDetailVM(
                providerID: providerID,
                providerRepository: providerRepository
            )
        )
    }

    // MARK: - Body
    var body: some View {
        viewUI
            .task(id: providerID) {
                await vm.load()
            }
    }
}

// MARK: - UI Elements
extension ProviderDetailScreen {
    // MARK: - View UI
    private var viewUI: some View {
        BaseScreenView(navigationTitle: vm.provider?.name ?? "detail.title.fallback".localized) {
            content
        }
    }

    @ViewBuilder
    private var content: some View {
        if let provider = vm.provider {
            providerScroll(provider: provider)
        } else if vm.isLoading || !vm.hasLoadedOnce {
            LoadingStateView(message: "detail.loading".localized)
        } else if let message = vm.errorMessage {
            ErrorStateView(message: message) {
                Task { await vm.load() }
            }
        } else {
            EmptyStateView(
                systemImageName: "person.crop.circle.badge.questionmark",
                title: "detail.not_found.title".localized,
                message: "detail.not_found.message".localized
            )
        }
    }

    private func providerScroll(provider: Provider) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ProviderDetailHeaderView(provider: provider)

                ProviderBioSectionView(bio: provider.bio)

                ProviderContactSectionView(contact: provider.contact)

                Spacer(minLength: 24)
            }
            .padding(.vertical, 16)
        }
        .refreshable {
            await vm.load()
        }
    }
}

#Preview {
    NavigationStack {
        ProviderDetailScreen(
            providerID: MockProviders.all[0].id,
            providerRepository: MockProviderRepository()
        )
    }
}
