//
//  DesignTokens.swift
//  lokaldeCaseStudy
//
//  Single source of truth for layout magic numbers (spacing, corner
//  radii, icon sizes, opacities). Concentrating them here keeps the
//  visual language consistent across screens and makes future theme
//  / brand changes a one-file edit.
//

import Foundation

enum DesignTokens {
    enum Spacing {
        static let xxs: CGFloat = 2
        static let xs: CGFloat = 4
        static let s: CGFloat = 6
        static let m: CGFloat = 8
        static let l: CGFloat = 12
        static let xl: CGFloat = 14
        static let xxl: CGFloat = 16
        static let xxxl: CGFloat = 20
        static let huge: CGFloat = 24
    }

    enum Radius {
        static let iconSmall: CGFloat = 8
        static let icon: CGFloat = 10
        static let card: CGFloat = 14
        static let cardLarge: CGFloat = 16
        static let cardHero: CGFloat = 20
    }

    enum IconTile {
        static let sizeSmall: CGFloat = 32
        static let size: CGFloat = 36
    }

    enum AvatarSize {
        static let row: CGFloat = 56
        static let hero: CGFloat = 96
    }

    enum Opacity {
        static let cardStroke: Double = 0.05
        static let ratingBadge: Double = 0.12
        static let badgeFill: Double = 0.15
        static let avatarFill: Double = 0.18
    }
}
