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
                .navigationTitle("Главная")
            }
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
                "Найти на inDeal",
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
            EmptyView()
        case .results(let advertisements):
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(advertisements) { advertisement in
                        advertisementRow(advertisement)
                    }
                }
            }
            .scrollDismissesKeyboard(.interactively)
            
        case .empty:
            ContentUnavailableView(
                "Ничего не найдено",
                systemImage: "magnifyingglass",
                description: Text("Попробуйте изменить запрос")
            )
        }
    }
    
    func advertisementRow(_ advertisement: Advertisement) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(advertisement.title)
                .font(.headline)
            
            Text(advertisement.price, format: .currency(code: "RUB"))
                .font(.subheadline)
                .fontWeight(.semibold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    HomeView(
        viewModel: HomeViewModel(
            repository: LocalAdvertisementRepository()
        )
    )
}
