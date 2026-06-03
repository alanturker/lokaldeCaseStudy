//
//  SortOption.swift
//  lokaldeCaseStudy
//
//  Ordering applied to the provider list. `.recommended` is the
//  default and preserves the repository order so nothing is reordered
//  until the user explicitly opts in.
//

import Foundation

enum SortOption: String, CaseIterable, Identifiable, Hashable {
    case recommended
    case ratingHigh
    case mostReviews
    case alphabetical

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .recommended:  return "sort.recommended".localized
        case .ratingHigh:   return "sort.rating_high".localized
        case .mostReviews:  return "sort.most_reviews".localized
        case .alphabetical: return "sort.alphabetical".localized
        }
    }

    var systemImageName: String {
        switch self {
        case .recommended:  return "sparkles"
        case .ratingHigh:   return "star.fill"
        case .mostReviews:  return "text.bubble.fill"
        case .alphabetical: return "textformat"
        }
    }
}
