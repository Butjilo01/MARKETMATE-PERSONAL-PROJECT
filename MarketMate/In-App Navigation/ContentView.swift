//
//  ContentView.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI

struct ContentView: View {
    @AppStorage("hasSetupShop") var hasSetupShop: Bool = false
    @State private var isLoggedIn: Bool = true
    
    var body: some View {
        Group {
            if !hasSetupShop {
                //MARK: 1. First time? Show Setup
                OnboardingSetupView()
            } else if !isLoggedIn {
                //MARK: 2. Setup done but not logged in? Show Login
                // LoginView()
                Text("Login Screen Placeholder")
            } else {
                //MARK: 3. Ready to go? Show the Dashboard
                DashBoard()
            }
        }
        .animation(.easeInOut, value: hasSetupShop)
    }
}
