//
//  ConcertTracker_NoahDoesCodingApp.swift
//  ConcertTracker_NoahDoesCoding
//
//  Created by app-kaihatsusha on 22/12/2026.
//  Copyright © 2026 app-kaihatsusha. All rights reserved.
//

import SwiftUI
import SwiftData

@main
struct ConcertTracker_NoahDoesCodingApp: App {
    
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    // TODO: - only for testing - needs removing for shipment
    init() {
        UserDefaults.standard.removeObject(forKey: "hasCompletedOnboarding")
    }
    
    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                MainTabView()
            } else {
                OnboardingView()
            }
        }
        .modelContainer(for:Show.self)
    }
}
