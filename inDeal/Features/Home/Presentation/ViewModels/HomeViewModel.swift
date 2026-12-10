//
//  HomeViewModel.swift
//  inDeal
//
//  Created by Andrew on 01.12.2026.
//

import Foundation

@MainActor
@Observable
final class HomeViewModel {

    var searchAdvertisement = ""
    
    private(set) var advertisements: [Advertisement]

    init(repository: any AdvertisementRepository) {
        self.advertisements = repository.fetchAdvertisements()
    }
    
    var recommendedAdvertisements: [Advertisement] {
        Array(advertisements.prefix(3))
    }
    
    var searchState: HomeSearchState {
        let query = searchAdvertisement.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        
        guard !query.isEmpty else {
            return .idle
        }
        
        let results = advertisements.filter {
            $0.title.localizedCaseInsensitiveContains(query)
        }
        
        guard !results.isEmpty else {
            return .empty
        }

        return .results(results)
    }
}
