//
//  ContactURLBuilder.swift
//  lokaldeCaseStudy
//
//  Pure URL construction helpers for the contact channels rendered
//  by ProviderContactSectionView. Lives in Common/Utilities so it
//  can be unit-tested in isolation from any view.
//

import Foundation

enum ContactURLBuilder {
    /// `tel://` accepts digits, `+`, `*` and `#`. Strip everything
    /// else so formatted display numbers (with spaces, dashes,
    /// parentheses) still produce a valid call link.
    static func phone(from raw: String) -> URL? {
        let allowed: Set<Character> = Set("+0123456789*#")
        let digits = raw.filter { allowed.contains($0) }
        guard !digits.isEmpty else { return nil }
        return URL(string: "tel://\(digits)")
    }

    static func email(_ value: String) -> URL? {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        return URL(string: "mailto:\(trimmed)")
    }

    static func website(_ value: String) -> URL? {
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        return URL(string: trimmed)
    }

    /// Apple Maps universal link. iOS opens the Maps app directly;
    /// platforms without Maps fall through to a web map.
    static func map(for address: String) -> URL? {
        let trimmed = address.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        let encoded = trimmed.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? trimmed
        return URL(string: "http://maps.apple.com/?q=\(encoded)")
    }
}
