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
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding: Bool = false
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    
    var body: some Scene {
        WindowGroup {
            if isLoggedIn {
                RootView()  
            } else {
                AuthCoordinatorView()
            }
        }
    }
}
