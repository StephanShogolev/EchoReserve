//
//  MockCatalohRepository.swift
//  EchoReserve
//
//  Created by Stephan Shogolev on 25.12.2026.
//

import Foundation

enum MockScenario: Sendable {
    case normal
    case empty
    case networkError
}

final class MockCatalogRepository: CatalogRepository {
    private let scenario: MockScenario
    private let spaces: [Space]
    
    init(scenario: MockScenario = .normal) {
        self.scenario = scenario
        let now = Date()
        self.spaces = [
            Space (id: UUID(), title: "Лофт \"Свет\"", category: "Фотостудия", pricePerHour: 1800, rating: 4.9, imageURLs: [], updatedAt: now),
            Space(id: UUID(), title: "Переговорная А4", category: "Коворкинг", pricePerHour: 900, rating: 4.6, imageURLs: [], updatedAt: now),
            Space(id: UUID(), title: "Мастерская керамики", category: "Мастерская", pricePerHour: 1400, rating: 4.8, imageURLs: [], updatedAt: now)
            
        ]
    }
    
    
    func loadSpaces(query: String, category: String?) async throws -> [Space] {
        try await Task.sleep(for: .milliseconds(400))
        
        switch scenario {
        case .networkError:
            throw URLError(.notConnectedToInternet)
        case .empty:
            return []
        case .normal:
            return spaces.filter { space in
                let matchesCategory = category == nil || category == "Все" || space.category == category
                let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
                let matchesQuery = trimmed.isEmpty || space.title.localizedCaseInsensitiveContains(trimmed) || space.category.localizedCaseInsensitiveContains(trimmed)
                return matchesCategory && matchesQuery
                
            }
        }
    }
}
