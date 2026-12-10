//
//  HomeViewModelTests.swift
//  inDealTests
//
//  Created by Andrew on 06.12.2026.
//

import Foundation
import Testing
@testable import inDeal

@MainActor
@Suite("HomeViewModel Tests")
struct HomeViewModelTests {
    
    private let phone = AdvertisementFixtures.phone
    private let laptop = AdvertisementFixtures.laptop
    
    private func makeSUT() -> HomeViewModel {
        let repository = MockAdvertisementRepository(advertisements: [phone, laptop])
        
        return HomeViewModel(repository: repository)
    }
    
    // MARK: - Initial State
    
    @Test("Search text is empty initially")
    func initialSearchTextIsEmpty() {
        // Arrange
        let sut = makeSUT()
        
        // Assert
        #expect(sut.searchAdvertisement.isEmpty)
    }
    
    @Test("Initial search state is idle")
    func initialSearchStateIsIdle() {
        // Arrange
        let sut = makeSUT()
        
        // Assert
        #expect(sut.searchState == .idle)
    }
    
    // MARK: - Empty Query
    
    @Test("Empty queries return idle state", arguments: ["", " ", "   ", "\n", "\t"])
    func emptyQueryReturnsIdleState(query: String) {
        // Arrange
        let sut = makeSUT()
        
        // Act
        sut.searchAdvertisement = query
        
        // Assert
        #expect(sut.searchState == .idle)
    }
    
    // MARK: - Successful Search
    @Test("Search returns matching advertisements")
    func searchReturnsMatchingAdvertisements() {
        // Arrange
        let sut = makeSUT()
        
        // Act
        sut.searchAdvertisement = "iPhone"
        
        // Assert
        #expect(sut.searchState == .results([phone]))
    }
    
    
    @Test(
        "Search handles partial matches, case and whitespace",
        arguments: ["iPhone", "IPHONE", "iphone", "iPh", "  iPhone  ", "\niPhone\n"]
    )
    func searchHandlesDifferentQueryFormats(query: String) {
        // Arrange
        let sut = makeSUT()
        
        // Act
        sut.searchAdvertisement = query
        
        // Assert
        #expect(sut.searchState == .results([phone]))
    }
    
    
    // MARK: - No Results
    
    @Test("Unknown query returns empty state")
    func unknownQueryReturnsEmptyState() {
        // Arrange
        let sut = makeSUT()
        
        // Act
        sut.searchAdvertisement = "Samsung"
        
        // Assert
        #expect(sut.searchState == .empty)
    }
    
    @Test("Search does not match advertisement description")
    func searchDoesNotMatchDescription() {
        // Arrange
        let sut = makeSUT()
        
        // Act
        sut.searchAdvertisement = "Laptop"
        
        // Assert
        #expect(sut.searchState == .empty)
    }
    
    // MARK: - State Transitions
    
    @Test("Clearing successful search returns idle state")
    func clearingSearchReturnsIdleState() {
        // Arrange
        let sut = makeSUT()
        
        // Act
        sut.searchAdvertisement = "iPhone"
        
        // Assert
        #expect(sut.searchState == .results([phone]))
        // Act
        sut.searchAdvertisement = ""
        
        // Assert
        #expect(sut.searchState == .idle)
    }
    
    @Test("Changing query updates search results")
    func changingQueryUpdatesResults() {
        // Arrange
        let sut = makeSUT()
        
        // Act
        sut.searchAdvertisement = "iPhone"
        
        // Assert
        #expect(sut.searchState == .results([phone]))
        
        // Act
        sut.searchAdvertisement = "MacBook"
        
        // Assert
        #expect(sut.searchState == .results([laptop]))
    }
    
    // MARK: - Empty Data Source
    
    @Test("Empty repository returns no search results")
    func emptyRepositoryReturnsEmptyState() {
        // Arrange
        let repository = MockAdvertisementRepository(
            advertisements: []
        )
        
        let sut = HomeViewModel(repository: repository)
        
        // Act
        sut.searchAdvertisement = "iPhone"
        
        // Assert
        #expect(sut.searchState == .empty)
    }
    
    @Test("Recommendations return first three advertisements in order")
    func recommendationsReturnFirstThreeAdvertisements() {
        // Arrange
        let advertisements = (1...5).map { index in
            Advertisement(
                id: UUID(),
                title: "Product \(index)",
                description: "Description",
                price: Double(index * 100)
            )
        }
        
        let repository = MockAdvertisementRepository(advertisements: advertisements)
        
        let sut = HomeViewModel(repository: repository)
        
        // Act
        let result = sut.recommendedAdvertisements
        
        // Assert
        #expect(result.count == 3)
        
        #expect(result.map(\.id) == [
            advertisements[0].id,
            advertisements[1].id,
            advertisements[2].id
        ])
    }
    
    @Test("Recommendations return all available advertisements")
    func recommendationsReturnAllAvailableAdvertisements() {
        // Arrange
        let advertisements = [phone, laptop]

        let repository = MockAdvertisementRepository(
            advertisements: advertisements
        )

        let sut = HomeViewModel(repository: repository)

        // Act
        let result = sut.recommendedAdvertisements

        // Assert
        #expect(result == advertisements)
    }
    
    @Test("Empty repository returns no recommendations")
    func emptyRepositoryReturnsNoRecommendations() {
        // Arrange
        let repository = MockAdvertisementRepository(advertisements: [])
        
        let sut = HomeViewModel(repository: repository)
        
        // Act
        let result = sut.recommendedAdvertisements
        
        // Assert
        #expect(result.isEmpty)
    }
    
    @Test(
        "Clearing search restores recommendations",
        arguments: ["", "   ", "\n", "\t"]
    )
    func clearingSearchRestoresRecommendations(query: String) {
        // Arrange
        let sut = makeSUT()
        let initialRecommendations = sut.recommendedAdvertisements

        // Act — search
        sut.searchAdvertisement = "iPhone"

        // Assert
        #expect(sut.searchState == .results([phone]))

        // Act — clear search
        sut.searchAdvertisement = query

        // Assert
        #expect(sut.searchState == .idle)
        #expect(sut.recommendedAdvertisements == initialRecommendations)
    }
    
    @Test("Search includes advertisements outside recommendations")
    func searchIncludesAdvertisementsOutsideRecommendations() {
        // Arrange
        let advertisements = (1...5).map { index in
            Advertisement(
                id: UUID(),
                title: "Product \(index)",
                description: "",
                price: 100
            )
        }

        let repository = MockAdvertisementRepository(
            advertisements: advertisements
        )

        let sut = HomeViewModel(repository: repository)

        // Act
        sut.searchAdvertisement = "Product 5"

        // Assert
        #expect(
            sut.searchState == .results([advertisements[4]])
        )
    }
}
