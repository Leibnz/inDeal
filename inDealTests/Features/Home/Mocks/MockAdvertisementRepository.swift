//
//  MockAdvertisementRepository.swift
//  inDealTests
//
//  Created by Andrew on 08.12.2026.
//

@testable import inDeal

final class MockAdvertisementRepository: AdvertisementRepository {
    
    private let advertisements: [Advertisement]
    
    init(advertisements: [Advertisement]) {
        self.advertisements = advertisements
    }
    
    func fetchAdvertisements() -> [Advertisement] {
        return advertisements
    }
    
    
}
