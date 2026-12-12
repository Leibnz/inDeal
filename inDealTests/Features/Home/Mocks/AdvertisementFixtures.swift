//
//  AdvertisementFixtures.swift
//  inDealTests
//
//  Created by Andrew on 09.12.2026.
//

import Foundation
@testable import inDeal

enum AdvertisementFixtures {

    static var phone: Advertisement {
        Advertisement(
            id: UUID(),
            title: "iPhone",
            description: "Smartphone",
            price: 100,
            category: .smartphones
        )
    }

    static var laptop: Advertisement {
        Advertisement(
            id: UUID(),
            title: "MacBook",
            description: "Laptop",
            price: 200,
            category: .computers
        )
    }
    
    static var headphones: Advertisement {
        Advertisement(
            id: UUID(),
            title: "AirPods",
            description: "Headphones",
            price: 50,
            category: .accessories
        )
    }

    static var secondPhone: Advertisement {
        Advertisement(
            id: UUID(),
            title: "iPhone 16",
            description: "Smartphone",
            price: 150,
            category: .smartphones
        )
    }
}
