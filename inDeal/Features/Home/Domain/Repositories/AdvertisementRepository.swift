//
//  AdvertisementRepository.swift
//  inDeal
//
//  Created by Andrew on 08.12.2026.
//

import Foundation

protocol AdvertisementRepository {
    func fetchAdvertisements() -> [Advertisement]
}
