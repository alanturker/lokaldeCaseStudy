//
//  ProviderFilterToolbarView.swift
//  lokaldeCaseStudy
//
//  Toolbar content for the filter sheet: Cancel on the leading edge,
//  semibold Apply on the trailing edge. Both buttons hand off to the
//  screen via callbacks so navigation / apply behaviour stays on the
//  screen layer (and the toolbar struct stays trivially testable).
//

import SwiftUI

struct ProviderFilterToolbarView: ToolbarContent {
    let onCancel: () -> Void
    let onApply: () -> Void

    var body: some ToolbarContent {
        ToolbarItem(placement: .topBarLeading) {
            Button("common.cancel".localized, action: onCancel)
        }

        ToolbarItem(placement: .topBarTrailing) {
            Button("common.apply".localized, action: onApply)
                .fontWeight(.semibold)
        }
    }
}
