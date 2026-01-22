//
//  MarketMateApp.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//

import SwiftUI
import SwiftData

@main
struct MarketMateApp: App {
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,   // keep your SwiftData models here
        ])
        
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )

        do {
            return try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            AppRootView()   // ✅ REPLACE ContentView() WITH THIS
        }
        .modelContainer(sharedModelContainer)
    }
}
