//
//  Models.swift
//  EchoReserve
//
//  Created by Stephan Shogolev on 25.12.2026.
//

import Foundation

struct Space: Identifiable, Hashable, Sendable {
    let id: UUID
    let title: String
    let category: String
    let pricePerHour: Int
    let rating: Double
    let imageURLs: [URL]
    let updatedAt: Date
}


enum BookingSyncStatus: String, Codable, Sendable {
    case pendingSync
    case confirmed
    case failed
    case canceled
}

struct BookingDraft: Hashable, Sendable {
    let spaceID: UUID
    let startAt: Date
    let endAt: Date
    let guestName: String
}


struct Booking: Identifiable, Hashable, Sendable {
    let id: UUID
    let spaceID: UUID
    let startAt: Date
    let endAt: Date
    let guestName: String
    let status: BookingSyncStatus
    let updatedAt: Date
}
