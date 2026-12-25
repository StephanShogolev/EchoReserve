//
//  EchoReserveApp.swift
//  EchoReserve
//
//  Created by Stephan Shogolev on 25.12.2026.
//

import SwiftUI

@main
struct EchoReserveApp: App {
    var body: some Scene {
        WindowGroup {
            CatalogView(repository: MockCatalogRepository(scenario: .normal))
        }
    }
}
