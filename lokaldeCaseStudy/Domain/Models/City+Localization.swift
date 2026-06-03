//
//  City+Localization.swift
//  lokaldeCaseStudy
//

import Foundation

extension City {
    var localizedName: String {
        "city.\(id)".localized(default: name)
    }
}
