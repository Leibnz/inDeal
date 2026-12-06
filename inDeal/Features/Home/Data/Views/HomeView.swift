//
//  ContentView.swift
//  inDeal
//
//  Created by Andrew on 25.11.2026.
//

import SwiftUI

struct HomeView: View {
    
    @State private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    ForEach(viewModel.filteredAdvertisements) { advertisement in
                        Text(advertisement.title)
                    }
                }
            }
            .navigationTitle("inDeal")
            .searchable(
                text: $viewModel.searchAdvertisement,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Найти на inDeal"
            )
        }
    }
}

#Preview {
    HomeView()
}
