//
//  Specialty+Localization.swift
//  lokaldeCaseStudy
//
//  Resolves a specialty's display name through the localization
//  catalog (`specialty.<id>` keys). Falls back to the English name
//  carried by the data layer if no entry exists for the active
//  language.
//

import Foundation

extension Specialty {
    var localizedName: String {
        "specialty.\(id)".localized(default: name)
    }
}
