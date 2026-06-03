//
//  ProvidersListScreen.swift
//  lokaldeCaseStudy
//
//  Entry screen of the Providers flow. Hosts the search field,
//  active-filter chips and the result list, and routes the user
//  to either the filter sheet or the detail screen.
//

import SwiftUI

struct ProvidersListScreen: View {
    // MARK: - Environment
    @Environment(Coordinator.self) private var navigator

    // MARK: - State
    @State private var vm: ProviderListVM
    @State private var showResetConfirmation: Bool = false

    // MARK: - Init
    init(providerRepository: ProviderRepositoryType) {
        self._vm = State(
            initialValue: ProviderListVM(providerRepository: providerRepository)
        )
    }

    // MARK: - Body
    var body: some View {
        viewUI
            .task(id: vm.query) {
                await vm.load()
            }
    }
}

// MARK: - UI Elements
extension ProvidersListScreen {
    // MARK: - View UI
    private var viewUI: some View {
        BaseScreenView(navigationTitle: "provider_list.title".localized, displayMode: .large) {
            VStack(spacing: 0) {
                ProviderListFilterBarView(
                    chips: vm.activeFilterChips,
                    onRemove: { vm.remove(chip: $0) },
                    onClearAll: { showResetConfirmation = true }
                )

                ProviderListHeaderView(
                    resultCount: vm.providers.count,
                    sort: vm.query.sort,
                    onSelectSort: { vm.setSort($0) }
                )

                content
            }
        }
        .searchable(
            text: $vm.searchText,
            placement: .navigationBarDrawer(displayMode: .always),
            prompt: Text("provider_list.search_prompt".localized)
        )
        .toolbar {
            ProviderListToolbarView(
                hasActiveFilters: vm.hasActiveFilters,
                onFilterTap: { navigateToFilter() },
                onResetTap: { showResetConfirmation = true }
            )
        }
        .alert("provider_list.alert.reset.title".localized, isPresented: $showResetConfirmation) {
            Button("common.cancel".localized, role: .cancel) {}
            Button("common.reset".localized, role: .destructive) { vm.clearFilters() }
        } message: {
            Text("provider_list.alert.reset.message".localized)
        }
    }

    // MARK: - Content (state-driven)
    @ViewBuilder
    private var content: some View {
        if !vm.providers.isEmpty {
            providerList(vm.providers)
        } else if vm.isLoading || !vm.hasLoadedOnce {
            LoadingStateView(message: "provider_list.loading".localized)
        } else if let message = vm.errorMessage {
            ErrorStateView(message: message) {
                Task { await vm.load() }
            }
        } else {
            ProviderListEmptyView(query: vm.query) {
                vm.clearFilters()
            }
        }
    }

    // MARK: - List
    private func providerList(_ providers: [Provider]) -> some View {
        List {
            Section {
                ForEach(providers) { provider in
                    Button {
                        navigateToDetail(provider: provider)
                    } label: {
                        ProviderListItemView(provider: provider)
                    }
                    .buttonStyle(.plain)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                }
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(Color(.systemGroupedBackground))
        .refreshable {
            await vm.load()
        }
    }
}

// MARK: - Navigation
extension ProvidersListScreen {
    private func navigateToFilter() {
        navigator.present(
            .providerFilter(
                initialQuery: vm.query,
                onApply: { updated in
                    vm.applyFilters(updated)
                }
            ),
            style: .sheet
        )
    }

    private func navigateToDetail(provider: Provider) {
        navigator.push(.providerDetail(providerID: provider.id))
    }
}

#Preview {
    NavigatorStack {
        ProvidersListScreen(providerRepository: MockProviderRepository())
    }
}
