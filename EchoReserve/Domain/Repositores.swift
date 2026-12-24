//
//  Repositores.swift
//  EchoReserve
//
//  Created by Stephan Shogolev on 25.12.2026.
//

import Foundation

enum ViewState<Value: Sendable>: Sendable {
    case idle
    case loading
    case loaded(Value)
    case empty
    case failed(String)
}

protocol CatalogRepository: Sendable {
    func loadSpaces(query: String, category: String?) async throws -> [Space]
}

protocol BookingRepository: Sendable {
    func fetchBookings() async throws -> [Booking]
    func createBooking(_ draft: BookingDraft) async throws -> Booking
    func cancelBooking(id: UUID) async throws
}
