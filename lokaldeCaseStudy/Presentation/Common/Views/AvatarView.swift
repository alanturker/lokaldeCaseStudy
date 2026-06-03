//
//  AvatarView.swift
//  lokaldeCaseStudy
//
//  Provider avatar with graceful fallback to colored initials when
//  no image URL is provided.
//

import SwiftUI

struct AvatarView: View {
    let imageURL: URL?
    let initials: String
    let size: CGFloat

    init(imageURL: URL?, initials: String, size: CGFloat = 48) {
        self.imageURL = imageURL
        self.initials = initials
        self.size = size
    }

    var body: some View {
        ZStack {
            background

            if let imageURL {
                AsyncImage(url: imageURL) { phase in
                    switch phase {
                    case .empty, .failure:
                        initialsLabel
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    @unknown default:
                        initialsLabel
                    }
                }
            } else {
                initialsLabel
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
    }

    private var background: some View {
        Circle()
            .fill(Color.accentColor.opacity(DesignTokens.Opacity.avatarFill))
    }

    private var initialsLabel: some View {
        Text(initials.isEmpty ? "?" : initials)
            .font(.system(size: size * 0.4, weight: .semibold))
            .foregroundStyle(Color.accentColor)
    }
}

#Preview {
    HStack(spacing: 16) {
        AvatarView(imageURL: nil, initials: "AD", size: 48)
        AvatarView(imageURL: nil, initials: "KA", size: 64)
        AvatarView(imageURL: nil, initials: "", size: 48)
    }
    .padding()
}
