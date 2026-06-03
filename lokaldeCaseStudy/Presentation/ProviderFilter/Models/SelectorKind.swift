//
//  SelectorKind.swift
//  lokaldeCaseStudy
//
//  Tags which option list the local multi-select sheet inside the
//  filter screen should render. Lives outside of `AppDestination`
//  because the multi-select is a feature-local sheet (sheet-from-
//  sheet through the global coordinator is fragile in iOS).
//

import Foundation

enum SelectorKind: String, Identifiable, Hashable, CaseIterable {
    case country, city, specialty, providerType

    var id: String { rawValue }
}
