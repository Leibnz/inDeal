//
//  ContentView.swift
//  inDeal
//
//  Created by Andrew on 25.11.2026.
//

import SwiftUI

struct HomeView: View {
    
    @State private var viewModel: HomeViewModel
    
    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    searchBar
                    searchContent
                    
                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 16)
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle("Главная")
        }
    }
}

// MARK: - UI Components

private extension HomeView {
    
    var searchBar: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.secondary)
            
            TextField(
                "Поиск по объявлениям",
                text: $viewModel.searchAdvertisement
            )
            .submitLabel(.search)
            
            if !viewModel.searchAdvertisement.isEmpty {
                Button {
                    viewModel.searchAdvertisement = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .accessibilityLabel("Очистить поиск")
            }
        }
        .padding(12)
        .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
    }
    
    @ViewBuilder
    var searchContent: some View {
        switch viewModel.searchState {
        case .idle:
            recommendatiobsSection
            
        case .results(let advertisements):
            LazyVStack(spacing: 12) {
                ForEach(advertisements) { advertisement in
                    AdvertisementCardView(advertisement: advertisement)
                }
            }
            
        case .empty:
            ContentUnavailableView(
                "Ничего не найдено",
                systemImage: "magnifyingglass",
                description: Text("Попробуйте изменить запрос")
            )
        }
    }
    
    @ViewBuilder
    var recommendatiobsSection: some View {
        let advertisements = viewModel.recommendedAdvertisements
        
        if !advertisements.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                Text("Рекомендации")
                    .font(.title2)
                    .fontWeight(.bold)
                    .accessibilityAddTraits(.isHeader)
                
                LazyVStack(spacing: 12) {
                    ForEach(advertisements) { advertisement in
                        AdvertisementCardView(advertisement: advertisement)
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView(
        viewModel: HomeViewModel(
            repository: LocalAdvertisementRepository()
        )
    )
    .environment(\.dynamicTypeSize, .accessibility3)
}
