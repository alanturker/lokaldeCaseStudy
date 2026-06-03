//
//  SortOrderLabelType.swift
//  lokaldeCaseStudy
//
//  Distinguishes the visual treatment used by SortMenuView. The
//  menu items themselves are identical across screens; only the
//  trigger label differs (small capsule chip vs. full-width row).
//

import Foundation

enum SortOrderLabelType {
    /// Compact capsule used inside the list header row.
    case listScreen
    /// Full-width section row used inside the filter sheet.
    case filterScreen
}
