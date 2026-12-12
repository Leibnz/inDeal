//
//  Advertisement.swift
//  inDeal
//
//  Created by Andrew on 04.12.2026.
//

import Foundation

struct Advertisement: Identifiable, Equatable {
    let id: UUID
    let title: String
    let description: String
    let price: Double
    let category: AdvertisementCategory
}
