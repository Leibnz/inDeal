//
//  CategoryView.swift
//  inDeal
//
//  Created by Andrew on 11.12.2026.
//

import SwiftUI

struct CategoryView: View {
    
    let category: AdvertisementCategory
    let advertisements: [Advertisement]
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(advertisements) { advertisement in
                    AdvertisementCardView(advertisement: advertisement)
                }
            }
            .padding(16)
        }
        .navigationTitle(category.title)
        .navigationBarTitleDisplayMode(.inline)
        .overlay {
            if advertisements.isEmpty {
                ContentUnavailableView("Нет объявлений", systemImage: "tray")
            }
        }
    }
}
