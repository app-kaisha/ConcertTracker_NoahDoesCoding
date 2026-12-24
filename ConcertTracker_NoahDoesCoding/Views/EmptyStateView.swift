//
//  EmptyStateView.swift
//  ConcertTracker_NoahDoesCoding
//
//  Created by app-kaihatsusha on 24/12/2026.
//  Copyright © 2026 app-kaihatsusha. All rights reserved.
//

import SwiftUI

struct EmptyStateView: View {
    
    let icon: String
    let title: String
    let message: String
    
    var body: some View {
        ContentUnavailableView(title, systemImage: icon, description: Text(message))
    }
}

#Preview {
    EmptyStateView(icon: "calendar", title: "Nothing", message: "No Planned Events")
}
