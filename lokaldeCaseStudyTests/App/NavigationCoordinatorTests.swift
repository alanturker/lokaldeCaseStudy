//
//  NavigationCoordinatorTests.swift
//  lokaldeCaseStudyTests
//
//  Pins down the small state machine that drives the entire app's
//  navigation: push / pop / popToRoot / present / dismiss. Tested
//  with a trivial inline destination so the tests do not depend on
//  the full AppDestination hierarchy.
//

import Testing
@testable import lokaldeCaseStudy

private enum TestDestination: Destination {
    case home
    case detail(id: String)

    var id: String {
        switch self {
        case .home: return "home"
        case .detail(let id): return "detail-\(id)"
        }
    }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
    static func == (lhs: TestDestination, rhs: TestDestination) -> Bool {
        lhs.id == rhs.id
    }
}

@Suite("NavigationCoordinator")
@MainActor
struct NavigationCoordinatorTests {

    @Test("Initial state is empty")
    func initialState() {
        let nav = NavigationCoordinator<TestDestination>()
        #expect(nav.path.isEmpty)
        #expect(nav.sheet == nil)
        #expect(nav.fullScreen == nil)
    }

    @Test("push appends to the path")
    func push_appends() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.push(.detail(id: "1"))
        nav.push(.detail(id: "2"))

        #expect(nav.path.count == 2)
        #expect(nav.path.last == .detail(id: "2"))
    }

    @Test("pop removes the last entry but leaves the rest intact")
    func pop_removesLast() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.push(.detail(id: "1"))
        nav.push(.detail(id: "2"))

        nav.pop()

        #expect(nav.path.count == 1)
        #expect(nav.path.last == .detail(id: "1"))
    }

    @Test("pop on an empty stack is a no-op")
    func pop_emptyIsNoOp() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.pop()
        #expect(nav.path.isEmpty)
    }

    @Test("popToRoot clears the path, sheet and fullScreen")
    func popToRoot_clearsEverything() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.push(.detail(id: "1"))
        nav.push(.detail(id: "2"))
        nav.present(.detail(id: "sheet"), style: .sheet)
        nav.present(.detail(id: "full"), style: .fullScreen)

        nav.popToRoot()

        #expect(nav.path.isEmpty)
        #expect(nav.sheet == nil)
        #expect(nav.fullScreen == nil)
    }

    @Test("present(_:style:.sheet) assigns sheet and leaves fullScreen")
    func present_sheet() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.present(.detail(id: "s"), style: .sheet)

        #expect(nav.sheet == .detail(id: "s"))
        #expect(nav.fullScreen == nil)
    }

    @Test("present(_:style:.fullScreen) assigns fullScreen and leaves sheet")
    func present_fullScreen() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.present(.detail(id: "f"), style: .fullScreen)

        #expect(nav.fullScreen == .detail(id: "f"))
        #expect(nav.sheet == nil)
    }

    @Test("dismissSheet clears sheet only")
    func dismissSheet_clearsSheetOnly() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.present(.detail(id: "s"), style: .sheet)
        nav.present(.detail(id: "f"), style: .fullScreen)

        nav.dismissSheet()

        #expect(nav.sheet == nil)
        #expect(nav.fullScreen == .detail(id: "f"))
    }

    @Test("dismissFullScreen clears fullScreen only")
    func dismissFullScreen_clearsFullScreenOnly() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.present(.detail(id: "s"), style: .sheet)
        nav.present(.detail(id: "f"), style: .fullScreen)

        nav.dismissFullScreen()

        #expect(nav.fullScreen == nil)
        #expect(nav.sheet == .detail(id: "s"))
    }

    @Test("present overwrites a previous presentation of the same style")
    func present_replacesSameStyle() {
        let nav = NavigationCoordinator<TestDestination>()
        nav.present(.detail(id: "first"), style: .sheet)
        nav.present(.detail(id: "second"), style: .sheet)

        #expect(nav.sheet == .detail(id: "second"))
    }
}
