//
//  ProviderType.swift
//  lokaldeCaseStudy
//
//  High-level facility classification used both for filtering and
//  for the badge shown on list / detail cards. `CaseIterable` means
//  filter UIs can enumerate the options without a hand-written list.
//

import SwiftUI

enum ProviderType: String, CaseIterable, Identifiable, Hashable {
    case clinic
    case hospital
    case pharmacy
    case laboratory

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .clinic:     return "provider_type.clinic".localized
        case .hospital:   return "provider_type.hospital".localized
        case .pharmacy:   return "provider_type.pharmacy".localized
        case .laboratory: return "provider_type.laboratory".localized
        }
    }

    var systemImageName: String {
        switch self {
        case .clinic:     return "stethoscope"
        case .hospital:   return "cross.case.fill"
        case .pharmacy:   return "pills.fill"
        case .laboratory: return "testtube.2"
        }
    }

    var tint: Color {
        switch self {
        case .clinic:     return .teal
        case .hospital:   return .blue
        case .pharmacy:   return .green
        case .laboratory: return .purple
        }
    }
}
