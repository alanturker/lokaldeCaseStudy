//
//  Country+Localization.swift
//  lokaldeCaseStudy
//

import Foundation

extension Country {
    var localizedName: String {
        "country.\(id)".localized(default: name)
    }
}
