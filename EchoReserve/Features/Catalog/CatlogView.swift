//
//  CatlogView.swift
//  EchoReserve
//
//  Created by Stephan Shogolev on 25.12.2026.
//

import SwiftUI

struct CatalogView: View {
    private let repository: CatalogRepository
    
    @State private var state: ViewState<[Space]> = .idle
    @State private var searchText = ""
    @State private var selectedCategory = "Все"
    
    private var categories = ["Все", "Фотостудия", "Коворкинг", "Мастерская"]
    
    init(repository: CatalogRepository) {
        self.repository = repository
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                categoryPicker
                content
            }
            .navigationTitle("Каталог")
            .searchable(text: $searchText, prompt: "поиск зала или категории")
            .task(id: "\(selectedCategory) |\(searchText)") {
                await load()
            }
        }
    }
    
    
    private var categoryPicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(categories, id: \.self) { category in
                    Button(category) {
                        selectedCategory = category
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(selectedCategory == category ? .accentColor : .secondary.opacity(0.2))
                    .foregroundStyle(selectedCategory == category ? .white : .primary)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch state {
        case .idle, .loading:
            ProgressView("Загружаем площадки...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            
        case .empty:
            ContentUnavailableView(
                "Ничего не найдено",
                systemImage: "magnifyingglass",
                description: Text("Попробуйте изменить фильтр или запрос.")
            )
            
        case .failed(let message):
            ContentUnavailableView {
                Label("Ошибка загрузки!", systemImage: "wifi.exclamationmark")
            } description: {
                Text(message)
            } actions: {
                Button("Повторить") {
                    Task { await load() }
                }
            }
            
        case .loaded(let spaces):
            List(spaces) {space in
                NavigationLink(value: space) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(space.title)
                            .font(.headline)
                        HStack {
                            Text(space.category)
                            Spacer()
                            Text("\(space.pricePerHour) Р/ч")
                            Text("★ \(space.rating, specifier: "%.1f")")
                        }
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationDestination(for: Space.self) { space in
                SpaceDetailView(space: space)
            }
            .refreshable {
                await load()
            }
        }
    }
    
    
    private func load() async {
        state = .loading
        
        do {
            let result = try await repository.loadSpaces(
                query: searchText,
                category: selectedCategory
                
            )
            state = result.isEmpty ? .empty : .loaded(result)
        } catch is CancellationError {
            
        } catch {
            state = .failed("Не удалось получить список площадок. Проверте подключение.")
        }
    }
}
