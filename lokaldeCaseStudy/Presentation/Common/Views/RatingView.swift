//
//  RatingView.swift
//  lokaldeCaseStudy
//
//  Reusable rating display. Renders a "Not rated" label when no
//  rating is available so callers do not have to special-case it.
//

import SwiftUI

struct RatingView: View {
    enum Style {
        case compact
        case detailed
    }

    let rating: Double?
    let reviewCount: Int?
    let style: Style

    init(rating: Double?, reviewCount: Int? = nil, style: Style = .compact) {
        self.rating = rating
        self.reviewCount = reviewCount
        self.style = style
    }

    var body: some View {
        Group {
            if let rating, rating > 0 {
                HStack(spacing: DesignTokens.Spacing.xs) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.system(size: style == .detailed ? 16 : 13))
                        .accessibilityHidden(true)

                    Text(String(format: "%.1f", rating))
                        .font(style == .detailed ? .headline : .subheadline)
                        .fontWeight(.semibold)

                    if let reviewCount, reviewCount > 0 {
                        Text(verbatim: "(\(reviewCount))")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
            } else {
                Text("rating.not_rated".localized)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabelText)
    }

    private var accessibilityLabelText: String {
        guard let rating, rating > 0 else {
            return "rating.not_rated".localized
        }
        let formatted = String(format: "%.1f", rating)
        if let reviewCount, reviewCount > 0 {
            return "\(formatted) ★ (\(reviewCount))"
        }
        return "\(formatted) ★"
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 12) {
        RatingView(rating: 4.8, reviewCount: 128)
        RatingView(rating: 4.3)
        RatingView(rating: nil, reviewCount: nil)
        RatingView(rating: 4.9, reviewCount: 410, style: .detailed)
    }
    .padding()
}
