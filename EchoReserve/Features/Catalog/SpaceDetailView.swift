//
//  SpaceDetailView.swift
//  EchoReserve
//
//  Created by Stephan Shogolev on 25.12.2026.
//

import SwiftUI

struct SpaceDetailView: View {
    let space: Space
    @State private var showBookingSheet = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.secondary.opacity(0.15))
                    .frame(height:200)
                    .overlay {
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                    }
                Text(space.title)
                    .font(.title2.bold())
                
                HStack {
                    Text(space.category)
                    Spacer()
                    
                }
            }
        }
    }
}
