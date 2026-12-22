//
//  AttendedView.swift
//  ConcertTracker_NoahDoesCoding
//
//  Created by app-kaihatsusha on 22/12/2026.
//  Copyright © 2026 app-kaihatsusha. All rights reserved.
//

import SwiftUI

struct AttendedView: View {
    
    @State private var shows: [Show] = []
    
    var body: some View {
        NavigationStack {
            List(shows) { show in
                Text(show.artistName)
            }
            .navigationTitle("Attended")
            .toolbar {
                Button("Add show!", systemImage: "plus") {
                    shows.append(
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
}
