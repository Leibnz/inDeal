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
    
    // MARK: - Recommendations
    
    var recommendedAdvertisements: [Advertisement] {
        Array(advertisements.prefix(3))
    }
    
    // MARK: - Categories
    
    var availableCategories: [AdvertisementCategory] {
        let categories = Set(advertisements.map(\.category))
        
        return AdvertisementCategory.allCases.filter {
            categories.contains($0)
        }
    }
    
    func advertisements(for category: AdvertisementCategory) -> [Advertisement] {
        advertisements.filter {
            $0.category == category
        }
    }
    
    // MARK: - Search
    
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
