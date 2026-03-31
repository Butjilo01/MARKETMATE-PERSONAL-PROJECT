//
//  Onboarding.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//

import SwiftUI

struct OnboardingSetupView: View {
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding: Bool = false
    @AppStorage("shopName") var shopName: String = ""
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Set Up Your Shop")
                .font(.largeTitle.bold())
            
            Text("Give your business a name so customers can identify you.")
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            TextField("Shop Name (e.g. MarketMate Central)", text: $shopName)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                .padding(.horizontal)
            
            
            Button(action: {
                if !shopName.isEmpty {
                    withAnimation(.spring()) {
                        hasSeenOnboarding = true
                    }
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
        .padding(.top, 60)
    }
}

#Preview {
    OnboardingSetupView()
}
