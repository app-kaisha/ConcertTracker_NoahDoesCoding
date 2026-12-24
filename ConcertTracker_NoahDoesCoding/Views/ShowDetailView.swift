//
//  ShowDetailView.swift
//  ConcertTracker_NoahDoesCoding
//
//  Created by app-kaihatsusha on 24/12/2026.
//  Copyright © 2026 app-kaihatsusha. All rights reserved.
//

import SwiftUI

struct ShowDetailView: View {
    
    @Bindable var show: Show
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var showingEditSheet = false
    @State private var showingDeleteAlert = false
    @State private var newSetlistEntry = ""
    
    var body: some View {
        
        List {
            Section("Show Info") {
                LabeledContent("Artist", value: show.artistName)
                LabeledContent("Venue", value: show.venueName)
                LabeledContent("City", value: show.city)
                LabeledContent("Date", value: show.date.formatted(date: .long, time: .omitted))
                LabeledContent("Status", value: show.status.rawValue.capitalized)
            }
            
            if show.status == .attended {
                Section("Rating") {
                    StarRatingView(rating: Binding(get: {
                        show.rating ?? 0
                    }, set: {
                        show.rating = $0 > 0 ? $0 : nil
                    }))
                }
            }
        }
    }
}

#Preview {
    ShowDetailView(show: Show(artistName: "Example Artist", venueName: "Sample Venue", city: "Sample City", date: .now, status: .attended))
}
