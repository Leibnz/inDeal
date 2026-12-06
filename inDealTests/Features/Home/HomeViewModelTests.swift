//
//  HomeViewModelTests.swift
//  inDealTests
//
//  Created by Andrew on 06.12.2026.
//

import Testing
@testable import inDeal

@MainActor
@Suite("HomeViewModel Tests")
struct HomeViewModelTests {
    
    @Test("Search text is empty initially")
    func initialSearchTextIsEmpty() {
        // Arrange
        let sut = HomeViewModel()
        
        // Assert
        #expect(sut.searchAdvertisement.isEmpty)
    }
    
    @Test("Empty search returns all advertisements")
    func emptySearchReturnsAllAdvertisements() {
        // Arrange
        let sut = HomeViewModel()
        
        // Act
        sut.searchAdvertisement = ""
        
        // Assert
        #expect(
            sut.filteredAdvertisements.map(\.id) == sut.advertisements.map(\.id)
        )
    }
    
    @Test("Search filters advertisements by title")
    func searchByTitle() {
        // Arrange
        let sut = HomeViewModel()
        
        // Act
        sut.searchAdvertisement = "iPhone"
        
        // Assert
        #expect(sut.filteredAdvertisements.count == 2)
        
        #expect(sut.filteredAdvertisements.map(\.title) == ["iPhone 17 Pro", "iPhone 16"])
    }
    
    @Test("Search returns no results for unknown query")
    func searchReturnsNoResults() {
        // Arrange
        let sut = HomeViewModel()
        
        // Act
        sut.searchAdvertisement = "Samsung"
        
        // Assert
        #expect(sut.filteredAdvertisements.isEmpty)
    }
}
