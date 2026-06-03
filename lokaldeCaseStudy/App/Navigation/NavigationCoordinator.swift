//
//  NavigationCoordinator.swift
//  lokaldeCaseStudy
//
//  Generic navigation coordinator that owns the navigation path
//  and any modal presentations for the app.
//

import SwiftUI

enum PresentationStyle {
    case sheet
    case fullScreen
}

protocol Destination: Hashable, Identifiable {}

@Observable
@MainActor
final class NavigationCoordinator<T: Destination> {
    var path: [T] = []
    var sheet: T?
    var fullScreen: T?

    func push(_ destination: T) {
        path.append(destination)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        sheet = nil
        fullScreen = nil
        path = []
    }

    func present(_ destination: T, style: PresentationStyle) {
        switch style {
        case .sheet:
            sheet = destination
        case .fullScreen:
            fullScreen = destination
        }
    }

    func dismissSheet() {
        sheet = nil
    }

    func dismissFullScreen() {
        fullScreen = nil
    }
}

typealias Coordinator = NavigationCoordinator<AppDestination>
