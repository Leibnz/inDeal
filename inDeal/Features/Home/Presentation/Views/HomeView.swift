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
            recommendationsSection
            categoriesSection
            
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
    var recommendationsSection: some View {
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
    
    @ViewBuilder
    var categoriesSection: some View {
        let categories = viewModel.availableCategories
        
        if !categories.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                Text("Категории")
                    .font(.title2)
                    .fontWeight(.bold)
                    .accessibilityAddTraits(.isHeader)
                
                ForEach(categories) { category in
                    NavigationLink {
                        CategoryView(
                            category: category,
                            advertisements: viewModel.advertisements(for: category)
                        )
                    } label: {
                        categoryRow(category)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
    
    func categoryRow(_ category: AdvertisementCategory) -> some View {
        HStack(spacing: 12) {
            Text(category.title)
                .font(.headline)
                .multilineTextAlignment(.leading)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
        .contentShape(Rectangle())
    }
}

#Preview {
    HomeView(viewModel: HomeViewModel(repository: LocalAdvertisementRepository()))
    .environment(\.dynamicTypeSize, .accessibility3)
}
