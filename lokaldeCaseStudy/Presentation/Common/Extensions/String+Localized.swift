//
//  String+Localized.swift
//  lokaldeCaseStudy
//
//  Tiny localization sugar so call sites can write `"key".localized`
//  instead of `NSLocalizedString("key", comment: "")`. Strings live
//  in `Localizable.xcstrings` (Xcode 15+ String Catalog) and are
//  resolved against the bundle's main localization at runtime.
//

import Foundation

extension String {
    /// Returns the localized value for the receiver as a key. Falls
    /// back to the key itself when no entry is found, so missing
    /// translations stay obviously visible during development.
    var localized: String {
        NSLocalizedString(self, comment: "")
    }

    /// Localized string with `String(format:)` interpolation. Use
    /// for entries that contain `%@`, `%d`, etc. placeholders.
    func localized(_ args: CVarArg...) -> String {
        String(
            format: NSLocalizedString(self, comment: ""),
            arguments: args
        )
    }

    /// Resolves the receiver as a key, but falls back to the supplied
    /// default value (rather than the key itself) when the catalog
    /// has no entry. Useful for content-derived keys (e.g.
    /// `"specialty.\(id)"`) where the data layer carries a usable
    /// English name.
    func localized(default fallback: String) -> String {
        NSLocalizedString(self, value: fallback, comment: "")
    }
}
