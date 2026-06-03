//
//  MockCountries.swift
//  lokaldeCaseStudy
//

import Foundation

enum MockCountries {
    static let turkey = Country(id: "tr", name: "Turkey", isoCode: "TR")
    static let germany = Country(id: "de", name: "Germany", isoCode: "DE")
    static let unitedKingdom = Country(id: "uk", name: "United Kingdom", isoCode: "UK")
    static let sweden = Country(id: "se", name: "Sweden", isoCode: "SE")
    static let unitedStates = Country(id: "us", name: "United States", isoCode: "US")

    static let all: [Country] = [
        turkey,
        germany,
        unitedKingdom,
        sweden,
        unitedStates
    ]
}
