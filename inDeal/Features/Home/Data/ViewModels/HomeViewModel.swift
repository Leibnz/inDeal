//
//  HomeViewModel.swift
//  inDeal
//
//  Created by Andrew on 01.12.2026.
//

import Foundation

@Observable
final class HomeViewModel {

    var searchAdvertisement = ""
    var advertisements: [Advertisement] = [
        Advertisement(id: UUID(), title: "iPhone 17 Pro", description: "Phone", price: 950),
        Advertisement(id: UUID(), title: "MacBook Pro M5", description: "Laptop", price: 1800),
        Advertisement(id: UUID(), title: "iPhone 16", description: "Phone", price: 650)
    ]

    var filteredAdvertisements: [Advertisement] {
        let query = searchAdvertisement.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !query.isEmpty else {
            return advertisements
        }

        return advertisements.filter { advertisement in
            advertisement.title.localizedCaseInsensitiveContains(query) ||
            advertisement.description.localizedCaseInsensitiveContains(query)
        }
    }
}
