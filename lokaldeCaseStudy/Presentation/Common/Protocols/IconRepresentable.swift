//
//  IconRepresentable.swift
//  lokaldeCaseStudy
//
//  Lightweight protocol that lets a value advertise its preferred
//  SF Symbol name. Concrete types (Specialty, ProviderType,
//  FilterChip.Kind, SortOption) already expose a `systemImageName`
//  property, so conformance is free and lets generic UIs default
//  their icon closures without a switch.
//
//  Used as a generic constraint by `MultiSelectSheet` (see its
//  convenience initializer) so callers can omit the icon closure
//  for items that already advertise an icon.
//

import Foundation

protocol IconRepresentable {
    var systemImageName: String { get }
}

// `Specialty: IconRepresentable` is declared in
// `Presentation/Common/Extensions/Specialty+Icon.swift`, where the
// id → SF Symbol mapping lives so the domain layer stays UI-free.
extension ProviderType: IconRepresentable {}
extension FilterChip.Kind: IconRepresentable {}
extension SortOption: IconRepresentable {}
