//
//  CategoryCardView.swift
//  inDeal
//
//  Created by Andrew on 12.12.2026.
//

import SwiftUI

struct CategoryCardView: View {
    
    let category: AdvertisementCategory
    
    @Environment(\.dynamicTypeSize)
    private var dynamicTypeSize
    
    var body: some View {
        VStack(spacing: 8) {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 90, maxHeight: 90)
                .accessibilityHidden(true)
            
            Text(category.title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .padding(12)
        .frame(maxWidth: .infinity)
        .aspectRatio(dynamicTypeSize.isAccessibilitySize ? nil : 1, contentMode: .fit)
        .background(backgroundColor, in: RoundedRectangle(cornerRadius: 16))
        .contentShape(Rectangle())
    }
}

// MARK: - Appearance

private extension CategoryCardView {

    var imageName: String {
        switch category {
        case .smartphones:
            return "category_smartphones"

        case .computers:
            return "category_computers"

        case .accessories:
            return "category_accessories"
        }
    }

    var backgroundColor: Color {
        switch category {
        case .smartphones:
            return .blue.opacity(0.12)

        case .computers:
            return .purple.opacity(0.12)

        case .accessories:
            return .orange.opacity(0.12)
        }
    }
}

#Preview {
    CategoryCardView(category: .smartphones)
        .frame(width: 120)
}
