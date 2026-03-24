//
//  Settings.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//


import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    @State private var storeName: String = "MarketMate Central"
    @State private var lowStockThreshold: Double = 10
    @State private var enablePushNotifs: Bool = true
    @State private var enableAutoReorder: Bool = false
    @State private var selectedCurrency: String = "USD ($)"
    
    let currencies = ["USD ($)", "EUR (€)", "GBP (£)", "ZAR (R)", "KES (Sh)"]
    
    var body: some View {
        NavigationStack {
            Form {
                // --- NEW SECTION: VENDOR PROFILE HEADER ---
                Section {
                    NavigationLink(destination: ProfileDetailView()) {
                        HStack(spacing: 15) {
                            // Profile Image Placeholder
                            Image(systemName: "person.crop.circle.fill.badge.checkmark")
                                .resizable()
                                .frame(width:50, height: 50)
                                .foregroundColor(.green)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Butjilo Dube")
                                    .font(.title3.bold())
                                Text("Premium Vendor • Member since 2024")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }
                
                
                Section(header: Text("Appearance")) {
                    HStack {
                        Image(systemName: isDarkMode ? "moon.stars.fill" : "sun.max.fill")
                            .foregroundColor(isDarkMode ? .purple : .orange)
                        Toggle("Dark Mode", isOn: $isDarkMode)
                    }
                }
                
                
                // --- SECTION: BUSINESS PROFILE ---
                
                Section(header: Text("Business Profile")) {
                    HStack {
                        Text("Store Name")
                        Spacer()
                        TextField("Store Name", text: $storeName)
                            .multilineTextAlignment(.trailing)
                            .foregroundColor(.secondary)
                    }
                    
                    Picker("Currency", selection: $selectedCurrency) {
                        ForEach(currencies, id: \.self) { curr in
                            Text(curr)
                        }
                    }
                }
                
                
                // --- SECTION: INVENTORY & ALERTS ---
                
                Section(header: Text("Inventory Settings"), footer: Text("MarketMate will alert you when stock falls below this percentage.")) {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Low Stock Threshold")
                            Spacer()
                            Text("\(Int(lowStockThreshold))%")
                                .foregroundColor(.green)
                                .bold()
                        }
                        
                        Slider(value: $lowStockThreshold, in: 1...50, step: 1)
                        
                        Slider(value: $lowStockThreshold, in: 1...100, step: 1)
                        
                            .tint(.green)
                    }
                    
                    Toggle("Auto-Draft Reorders", isOn: $enableAutoReorder)
                        .tint(.green)
                }
                
                
                // --- SECTION: NOTIFICATIONS ---
                Section(header: Text("Notifications")) {
                    Toggle("Push Notifications", isOn: $enablePushNotifs)
                    
                    
                    Section(header: Text("Notifications")) {
                        Toggle("Push Notifications", isOn: $enablePushNotifs)
                        
                        if enablePushNotifs {
                            NavigationLink("Notification Sounds") {
                                Text("Sound Selection Page")
                            }
                        }
                    }
                    
                    
                    
                    Section(header: Text("Security")) {
                        NavigationLink {
                            Text("Password Reset Flow")
                        } label: {
                            
                            Section(header: Text("Security")) {
                                NavigationLink(destination: ChangePasswordView()) {
                                    
                                    Label("Change Password", systemImage: "lock.shield")
                                }
                                
                                Label("Setup Two-Factor (2FA)", systemImage: "checkmark.shield")
                                    .foregroundColor(.blue)
                            }
                            
                            
                            
                            Section {
                                Button(role: .destructive) {
                                    // Log out logic
                                } label: {
                                    HStack {
                                        Spacer()
                                        Text("Log Out")
                                        Spacer()
                                    }
                                }
                            }
                        }
                        .navigationTitle("Settings")
                    }
                    .preferredColorScheme(isDarkMode ? .dark : .light)
                }
            }
        }
    }
}
            // Preview Provider
            #Preview {
                SettingsView()
            }
            
        
    

