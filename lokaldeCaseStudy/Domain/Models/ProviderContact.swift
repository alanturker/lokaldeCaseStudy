//
//  ProviderContact.swift
//  lokaldeCaseStudy
//
//  Every field is optional so the UI can gracefully hide rows
//  for providers that do not expose a given contact channel.
//

import Foundation

struct ProviderContact: Hashable {
    let phone: String?
    let email: String?
    let website: String?
    let address: String?

    var isEmpty: Bool {
        phone == nil && email == nil && website == nil && address == nil
    }
}
