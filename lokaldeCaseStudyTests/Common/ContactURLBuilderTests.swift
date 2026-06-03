//
//  ContactURLBuilderTests.swift
//  lokaldeCaseStudyTests
//

import Testing
import Foundation
@testable import lokaldeCaseStudy

@Suite("ContactURLBuilder")
struct ContactURLBuilderTests {

    @Test("phone strips formatting characters")
    func phone_stripsFormatting() {
        let url = ContactURLBuilder.phone(from: "+90 (212) 555-0101")
        #expect(url?.absoluteString == "tel://+902125550101")
    }

    @Test("phone returns nil for empty string after stripping")
    func phone_emptyAfterStrip() {
        #expect(ContactURLBuilder.phone(from: "abc") == nil)
        #expect(ContactURLBuilder.phone(from: "") == nil)
    }

    @Test("email builds a mailto link")
    func email_buildsMailto() {
        let url = ContactURLBuilder.email("user@example.com")
        #expect(url?.absoluteString == "mailto:user@example.com")
    }

    @Test("email returns nil for whitespace-only input")
    func email_blankIsNil() {
        #expect(ContactURLBuilder.email("   ") == nil)
    }

    @Test("website returns the trimmed URL as-is")
    func website_trims() {
        let url = ContactURLBuilder.website("  https://example.com  ")
        #expect(url?.absoluteString == "https://example.com")
    }

    @Test("map percent-encodes the address")
    func map_encodes() {
        let url = ContactURLBuilder.map(for: "Maslak Mah., Sariyer")
        #expect(url?.absoluteString.hasPrefix("http://maps.apple.com/?q=") == true)
        #expect(url?.absoluteString.contains("Maslak%20Mah") == true)
    }
}
