//
//  AttendedView.swift
//  ConcertTracker_NoahDoesCoding
//
//  Created by app-kaihatsusha on 22/12/2026.
//  Copyright © 2026 app-kaihatsusha. All rights reserved.
//

import SwiftUI
import SwiftData

struct AttendedView: View {
    
    @Query private var shows: [Show]
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationStack {
            List(shows) { show in
                Text(show.artistName)
            }
            .navigationTitle("Attended")
            .toolbar {
                Button("Add show!", systemImage: "plus") {
                    modelContext.insert(
                        Show(
                            artistName: "RadioHead",
                            venueName: "Maddison Garden",
                            city: "New York",
                            date: .now,
                            status: .attended
                        )
                    )
                }
            }
        }
    }
}

#Preview {
    AttendedView()
        .modelContainer(for: Show.self, inMemory: true)
}
