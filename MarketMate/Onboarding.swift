//
//  Onboarding.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//


import SwiftUI

struct LaunchView: View {
    @State private var isActive = false
    @State private var logoScale: CGFloat = 0.8
    @State private var logoOpacity: Double = 0.0
    
    // Check if the vendor has set up their shop yet
    @AppStorage("hasSetupShop") var hasSetupShop: Bool = false

    var body: some View {
        if isActive {
            if hasSetupShop {
                ContentView() // The file with your 5 tabs
            } else {
                OnboardingSetupView() // New Setup Wizard
            }
        } else {
            // --- THE SPLASH SCREEN ---
            ZStack {
                Color.green.ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Image(systemName: "leaf.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 100, height: 100)
                        .foregroundColor(.white)
                        .scaleEffect(logoScale)
                        .opacity(logoOpacity)
                    
                    Text("MARKETMATE")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .tracking(5)
                        .opacity(logoOpacity)
                }
            }
            .onAppear {
                // 2026 Smooth Animation
                withAnimation(.easeIn(duration: 1.2)) {
                    self.logoScale = 1.0
                    self.logoOpacity = 1.0
                }
                
                // Transition after 2.5 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

// 2. Setup Wizard (For first-time users)
struct OnboardingSetupView: View {
    @AppStorage("hasSetupShop") var hasSetupShop: Bool = false
    @State private var shopName = ""
    @State private var selectedCurrency = "USD ($)"
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Text("Welcome to MarketMate")
                    .font(.largeTitle.bold())
                
                Text("Let's set up your business profile to get started.")
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("What is your shop name?")
                        .font(.headline)
                    TextField("e.g. Green Valley Artisans", text: $shopName)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                
                Button(action: {
                    if !shopName.isEmpty {
                        hasSetupShop = true
                    }
                }) {
                    Text("Start Managing My Business")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(shopName.isEmpty ? Color.gray : Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }
                .disabled(shopName.isEmpty)
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.top, 50)
            .navigationTitle("Setup")
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    LaunchView()
}

