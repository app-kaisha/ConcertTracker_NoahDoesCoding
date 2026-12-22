//
//  MainTabView.swift
//  ConcertTracker_NoahDoesCoding
//
//  Created by app-kaihatsusha on 22/12/2026.
//  Copyright © 2026 app-kaihatsusha. All rights reserved.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Attended", systemImage: "music.mic") {
                AttendedView()
            }
            Tab("Upcoming", systemImage: "calendar") {
                UpcomingView()
            }
            Tab("Settings", systemImage: "gear") {
                SettingsView()
            }
        }
    }
}

#Preview {
    MainTabView()
}
