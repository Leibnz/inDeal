//
//  LocalAdvertisementRepository.swift
//  inDeal
//
//  Created by Andrew on 08.12.2026.
//

import Foundation

final class LocalAdvertisementRepository: AdvertisementRepository {
    
    private let advertisements: [Advertisement] = [
        Advertisement(
            id: UUID(),
            title: "iPhone 17 Pro",
            description: "Phone",
            price: 950,
            category: .smartphones
        ),
        Advertisement(
            id: UUID(),
            title: "MacBook Pro M5",
            description: "Laptop",
            price: 1800,
            category: .computers
        ),
        Advertisement(
            id: UUID(),
            title: "iPhone 16",
            description: "Phone",
            price: 650,
            category: .smartphones
        ),
        Advertisement(
            id: UUID(),
            title: "Apple Watch",
            description: "Smartwatch",
            price: 250,
            category: .accessories
        ),
        Advertisement(
            id: UUID(),
            title: "AirPods Pro",
            description: "Headphones",
            price: 200,
            category: .accessories
        )
    ]
    
    func fetchAdvertisements() -> [Advertisement] {
        return advertisements
    }
}
