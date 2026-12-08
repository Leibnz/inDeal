//
//  inDealApp.swift
//  inDeal
//
//  Created by Andrew on 25.11.2026.
//

import SwiftUI

@main
struct inDealApp: App {
    
    @State private var homeViewModel = HomeViewModel(repository: LocalAdvertisementRepository())
    
    var body: some Scene {
        WindowGroup {
            HomeView(viewModel: homeViewModel)
        }
    }
}
