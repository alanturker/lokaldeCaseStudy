//
//  ProviderFilterScreen.swift
//  lokaldeCaseStudy
//
//  Modal sheet that lets the user pick Countries, Cities, Specialties,
//  Provider Types and a Sort option. Each multi-select section opens
//  a local MultiSelectSheet; Sort uses an inline Menu. Communicates
//  back to the list through the `onApply` closure passed in via the
//  AppDestination, keeping data flow one-way.
//

import SwiftUI

struct ProviderFilterScreen: View {
    // MARK: - Environment
    @Environment(Coordinator.self) private var navigator

    // MARK: - State
    @State private var vm: ProviderFilterVM
    @State private var presentedSelector: SelectorKind?

    private let onApply: (ProviderQuery) -> Void

    // MARK: - Init
    init(
        initialQuery: ProviderQuery,
        providerRepository: ProviderRepositoryType,
        onApply: @escaping (ProviderQuery) -> Void
    ) {
        self._vm = State(
            initialValue: ProviderFilterVM(
                providerRepository: providerRepository,
                initialQuery: initialQuery
            )
        )
        self.onApply = onApply
    }

    // MARK: - Body
    var body: some View {
        NavigationStack {
            viewUI
                .task {
                    await vm.loadOptions()
                }
        }
    }
}

// MARK: - UI Elements
extension ProviderFilterScreen {
    // MARK: - View UI
    private var viewUI: some View {
        content
            .navigationTitle("filter.title".localized)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ProviderFilterToolbarView(
                    onCancel: { navigator.dismissSheet() },
                    onApply: {
                        onApply(vm.draft)
                        navigator.dismissSheet()
                    }
                )
            }
            .sheet(item: $presentedSelector) { kind in
                selectorSheet(for: kind)
            }
    }

    @ViewBuilder
    private var content: some View {
        if vm.lookups != nil {
            filtersList
        } else if vm.isLoading || !vm.hasLoadedOnce {
            LoadingStateView(message: "filter.loading".localized)
        } else if let message = vm.errorMessage {
            ErrorStateView(message: message) {
                Task { await vm.loadOptions() }
            }
        } else {
            EmptyStateView(
                title: "filter.empty.title".localized,
                message: "filter.empty.message".localized
            )
        }
    }

    // MARK: - Filters list
    private var filtersList: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                locationSection
                categorySection
                providerTypeSection
                sortSection

                resetButton
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 16)
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Sections
    private var locationSection: some View {
        SectionContainerView(title: "filter.section.location".localized) {
            VStack(spacing: DesignTokens.Spacing.m + 2) {
                FilterSelectionRowView(
                    icon: "globe",
                    title: "filter.row.countries".localized,
                    summary: vm.countrySummary,
                    isActive: !vm.draft.countryIDs.isEmpty
                ) {
                    presentedSelector = .country
                }

                FilterSelectionRowView(
                    icon: "building.2.fill",
                    title: "filter.row.cities".localized,
                    summary: vm.citySummary,
                    isActive: !vm.draft.cityIDs.isEmpty,
                    isDisabled: vm.draft.countryIDs.isEmpty,
                    disabledHint: "filter.row.disabled.country_first".localized
                ) {
                    presentedSelector = .city
                }
            }
        }
    }

    private var categorySection: some View {
        SectionContainerView(title: "filter.section.category".localized) {
            FilterSelectionRowView(
                icon: "stethoscope",
                title: "filter.row.specialties".localized,
                summary: vm.specialtySummary,
                isActive: !vm.draft.specialtyIDs.isEmpty
            ) {
                presentedSelector = .specialty
            }
        }
    }

    private var providerTypeSection: some View {
        SectionContainerView(title: "filter.section.provider_type".localized) {
            FilterSelectionRowView(
                icon: "cross.case.fill",
                title: "filter.row.type".localized,
                summary: vm.providerTypeSummary,
                isActive: !vm.draft.providerTypes.isEmpty
            ) {
                presentedSelector = .providerType
            }
        }
    }

    private var sortSection: some View {
        SectionContainerView(title: "filter.section.sort".localized) {
            SortMenuView(
                selected: vm.draft.sort,
                labelType: .filterScreen,
                onSelect: { vm.setSort($0) }
            )
        }
    }

    private var resetButton: some View {
        Button(role: .destructive) {
            vm.reset()
        } label: {
            Text("filter.action.reset".localized)
                .font(.subheadline)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .padding(.vertical, DesignTokens.Spacing.l)
                .background(
                    RoundedRectangle(cornerRadius: DesignTokens.Radius.card, style: .continuous)
                        .strokeBorder(Color.red.opacity(0.6), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
        .disabled(!vm.draft.hasActiveFilters)
        .padding(.top, DesignTokens.Spacing.m)
    }
}

// MARK: - Multi-select sheets
extension ProviderFilterScreen {
    @ViewBuilder
    func selectorSheet(for kind: SelectorKind) -> some View {
        if let lookups = vm.lookups {
            switch kind {
            case .country:
                MultiSelectSheet(
                    title: "filter.row.countries".localized,
                    items: lookups.countries,
                    labelForItem: { $0.localizedName },
                    iconForItem: { _ in "globe" },
                    selection: Binding(
                        get: { vm.draft.countryIDs },
                        set: { vm.setCountries($0) }
                    )
                )
            case .city:
                MultiSelectSheet(
                    title: "filter.row.cities".localized,
                    items: vm.availableCities,
                    labelForItem: { $0.localizedName },
                    iconForItem: { _ in "building.2.fill" },
                    selection: Binding(
                        get: { vm.draft.cityIDs },
                        set: { vm.setCities($0) }
                    )
                )
            case .specialty:
                // Uses the IconRepresentable convenience initializer
                // — no explicit `iconForItem` closure needed.
                MultiSelectSheet(
                    title: "filter.row.specialties".localized,
                    items: lookups.specialties,
                    labelForItem: { $0.localizedName },
                    selection: Binding(
                        get: { vm.draft.specialtyIDs },
                        set: { vm.setSpecialties($0) }
                    )
                )
            case .providerType:
                MultiSelectSheet(
                    title: "filter.section.provider_type".localized,
                    items: ProviderType.allCases,
                    labelForItem: { $0.displayName },
                    tintForItem: { $0.tint },
                    selection: Binding(
                        get: { Set(vm.draft.providerTypes.map(\.rawValue)) },
                        set: { rawIDs in
                            let types = Set(rawIDs.compactMap(ProviderType.init(rawValue:)))
                            vm.setProviderTypes(types)
                        }
                    )
                )
            }
        }
    }
}

#Preview {
    ProviderFilterScreen(
        initialQuery: ProviderQuery(),
        providerRepository: MockProviderRepository(),
        onApply: { _ in }
    )
    .environment(Coordinator())
}
