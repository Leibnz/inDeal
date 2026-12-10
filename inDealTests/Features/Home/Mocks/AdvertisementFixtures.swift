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
            price: 100
        )
    }

    static var laptop: Advertisement {
        Advertisement(
            id: UUID(),
            title: "MacBook",
            description: "Laptop",
            price: 200
        )
    }
}
