//
//  ProviderDetailVMTests.swift
//  lokaldeCaseStudyTests
//

import Testing
import Foundation
@testable import lokaldeCaseStudy

@Suite("ProviderDetailVM")
@MainActor
struct ProviderDetailVMTests {

    private func makeVM(
        for provider: Provider
    ) -> (StubProviderRepository, ProviderDetailVM) {
        let repo = StubProviderRepository()
        repo.providerForIDResult = provider
        let vm = ProviderDetailVM(providerID: provider.id, providerRepository: repo)
        return (repo, vm)
    }

    @Test("Initial state has no provider and no flags set")
    func initialState_isPristine() {
        let repo = StubProviderRepository()
        let vm = ProviderDetailVM(providerID: "any", providerRepository: repo)

        #expect(vm.provider == nil)
        #expect(!vm.isLoading)
        #expect(vm.errorMessage == nil)
        #expect(!vm.hasLoadedOnce)
    }

    @Test("Successful load surfaces the provider and clears loading flags")
    func load_success() async {
        let target = MockProviders.all[0]
        let (repo, vm) = makeVM(for: target)

        await vm.load()

        #expect(vm.provider?.id == target.id)
        #expect(vm.hasLoadedOnce)
        #expect(!vm.isLoading)
        #expect(vm.errorMessage == nil)
        #expect(repo.fetchProviderByIDCallCount == 1)
    }

    @Test("Load completes even when the repository returns nil")
    func load_unknownID_isNotAnError() async {
        let repo = StubProviderRepository()
        let vm = ProviderDetailVM(providerID: "does-not-exist", providerRepository: repo)

        await vm.load()

        #expect(vm.provider == nil)
        #expect(vm.hasLoadedOnce)
        #expect(!vm.isLoading)
        #expect(vm.errorMessage == nil)
    }

    @Test("Failed load surfaces an error message")
    func load_failure_setsErrorMessage() async {
        let repo = StubProviderRepository()
        repo.nextError = ProviderRepositoryError.randomFailure
        let vm = ProviderDetailVM(providerID: "any", providerRepository: repo)

        await vm.load()

        #expect(vm.provider == nil)
        #expect(vm.errorMessage != nil)
        #expect(vm.hasLoadedOnce)
        #expect(!vm.isLoading)
    }

    @Test("Failed re-load keeps the previously loaded provider visible")
    func load_failure_doesNotWipeProvider() async {
        let target = MockProviders.all[0]
        let (repo, vm) = makeVM(for: target)

        await vm.load()
        #expect(vm.provider?.id == target.id)

        repo.nextError = ProviderRepositoryError.randomFailure
        await vm.load()

        #expect(vm.provider?.id == target.id)
        #expect(vm.errorMessage != nil)
        #expect(!vm.isLoading)
    }

    @Test("Cancellation leaves the loaded provider untouched")
    func load_cancellation_doesNotWipeProvider() async {
        let target = MockProviders.all[0]
        let (repo, vm) = makeVM(for: target)

        await vm.load()
        #expect(vm.provider?.id == target.id)

        // The next call throws CancellationError. The VM contract is
        // that cancellation is a lifecycle signal, not a failure:
        // the previous provider stays visible and no error is set.
        repo.nextError = CancellationError()
        await vm.load()

        #expect(vm.provider?.id == target.id)
        #expect(vm.errorMessage == nil)
        #expect(vm.hasLoadedOnce)
    }
}
