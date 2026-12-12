//
//  AdvertisementCardView.swift
//  inDeal
//
//  Created by Andrew on 10.12.2026.
//

import SwiftUI

struct AdvertisementCardView: View {
    
    let advertisement: Advertisement
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(advertisement.title)
                .font(.headline)
            
            Text(advertisement.price, format: .currency(code: "RUB"))
                .font(.subheadline)
                .fontWeight(.semibold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(.quaternary,in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    AdvertisementCardView(
        advertisement: Advertisement(
            id: UUID(),
            title: "iPhone 17 Pro",
            description: "Phone",
            price: 950,
            category: .smartphones
        )
    )
    .padding()
}
