//
//  MockCities.swift
//  lokaldeCaseStudy
//

import Foundation

enum MockCities {
    // Turkey
    static let istanbul = City(id: "ist", name: "Istanbul", countryID: MockCountries.turkey.id)
    static let ankara = City(id: "ank", name: "Ankara", countryID: MockCountries.turkey.id)
    static let izmir = City(id: "izm", name: "Izmir", countryID: MockCountries.turkey.id)
    static let bursa = City(id: "brs", name: "Bursa", countryID: MockCountries.turkey.id)

    // Germany
    static let berlin = City(id: "ber", name: "Berlin", countryID: MockCountries.germany.id)
    static let munich = City(id: "mun", name: "Munich", countryID: MockCountries.germany.id)
    static let hamburg = City(id: "ham", name: "Hamburg", countryID: MockCountries.germany.id)

    // United Kingdom
    static let london = City(id: "lon", name: "London", countryID: MockCountries.unitedKingdom.id)
    static let manchester = City(id: "man", name: "Manchester", countryID: MockCountries.unitedKingdom.id)

    // Sweden
    static let stockholm = City(id: "sto", name: "Stockholm", countryID: MockCountries.sweden.id)
    static let gothenburg = City(id: "got", name: "Gothenburg", countryID: MockCountries.sweden.id)

    // United States
    static let newYork = City(id: "nyc", name: "New York", countryID: MockCountries.unitedStates.id)
    static let sanFrancisco = City(id: "sfo", name: "San Francisco", countryID: MockCountries.unitedStates.id)
    static let boston = City(id: "bos", name: "Boston", countryID: MockCountries.unitedStates.id)

    static let all: [City] = [
        istanbul, ankara, izmir, bursa,
        berlin, munich, hamburg,
        london, manchester,
        stockholm, gothenburg,
        newYork, sanFrancisco, boston
    ]
}
