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
    var body: some Scene {
        WindowGroup {
            AttendedView()
        }
        .modelContainer(for:Show.self)
    }
}
