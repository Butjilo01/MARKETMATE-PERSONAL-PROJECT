import SwiftUI

struct SettingsView: View {
    @ObservedObject var authViewModel: AuthViewModel
    
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = true
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("shopName") private var storeName: String = "MarketMate Central"
    
    @State private var lowStockThreshold: Double = 10
    @State private var enablePushNotifs: Bool = true
    @State private var enableAutoReorder: Bool = false
    @State private var selectedCurrency: String = "USD ($)"
    @State private var showLogoutAlert = false
    
    let currencies = ["USD ($)", "EUR (€)", "GBP (£)", "ZAR (R)", "KES (Sh)"]
    
    var body: some View {
        Form {
            // MARK: - VENDOR PROFILE
            Section {
                NavigationLink(destination: ProfileDetailView(authViewModel: authViewModel)) {
                    HStack(spacing: 15) {
                        Image(systemName: "person.crop.circle.fill.badge.checkmark")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.green)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(authViewModel.currentUserEmail ?? "MarketMate Vendor")
                                .font(.headline)
                            Text("Premium Vendor • Member since 2026")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            
            // MARK: - APPEARANCE
            Section(header: Text("Appearance")) {
                Toggle(isOn: $isDarkMode) {
                    Label("Dark Mode", systemImage: isDarkMode ? "moon.stars.fill" : "sun.max.fill")
                        .foregroundColor(isDarkMode ? .purple : .blue)
                }
            }
            
            // MARK: - BUSINESS PROFILE
            Section(header: Text("Business Profile")) {
                HStack {
                    Label("Store Name", systemImage: "shop.fill")
                    Spacer()
                    TextField("Store Name", text: $storeName)
                        .multilineTextAlignment(.trailing)
                        .foregroundColor(.secondary)
                }
                
                Picker(selection: $selectedCurrency, label: Label("Currency", systemImage: "dollarsign.circle")) {
                    ForEach(currencies, id: \.self) { curr in
                        Text(curr).tag(curr)
                    }
                }
            }
            
            // MARK: - INVENTORY LOGIC
            Section(header: Text("Inventory Settings"), footer: Text("MarketMate will alert you when stock falls below \(Int(lowStockThreshold))%.")) {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Low Stock Threshold")
                        Spacer()
                        Text("\(Int(lowStockThreshold))%")
                            .foregroundColor(.blue)
                            .bold()
                    }
                    Slider(value: $lowStockThreshold, in: 1...50, step: 1)
                }
                
                Toggle("Auto-Draft Reorders", isOn: $enableAutoReorder)
                    .tint(.green)
            }
            
            // MARK: - NOTIFICATIONS
            Section(header: Text("Notifications")) {
                Toggle("Push Notifications", isOn: $enablePushNotifs)
                
                if enablePushNotifs {
                    NavigationLink("Notification Sounds") {
                        Text("Sound Selection Page")
                    }
                }
            }
            
            // MARK: - SECURITY
            Section(header: Text("Security")) {
                NavigationLink(destination: ChangePasswordView(authViewModel: authViewModel)) {
                    Label("Change Password", systemImage: "lock.shield")
                }
                
                Button(action: { /* 2FA Logic */ }) {
                    Label("Setup Two-Factor (2FA)", systemImage: "checkmark.shield")
                        .foregroundColor(.blue)
                }
            }
            
            // MARK: - ACCOUNT ACTIONS
            Section {
                Button(role: .destructive) {
                    showLogoutAlert = true
                } label: {
                    HStack {
                        Spacer()
                        Label("Log Out", systemImage: "rectangle.portrait.and.arrow.right")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                }
            }
            
            // MARK: - FOOTER
            Section {
                VStack(alignment: .center, spacing: 4) {
                    Text("MarketMate for iOS")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                    Text("Version 1.0.4 (Build 2026)")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
            }
            .listRowBackground(Color.clear)
        }
        .navigationTitle("Settings")
        .preferredColorScheme(isDarkMode ? .dark : .light)
        // Logout Confirmation
        .alert("Log Out", isPresented: $showLogoutAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Log Out", role: .destructive) {
                Task {
                    await authViewModel.logOut()
                }
            }
        } message: {
            Text("Are you sure you want to log out of MarketMate?")
        }
    }
}

// MARK: - Dummy Views for Preview

#Preview {
    NavigationStack {
        SettingsView(authViewModel: AuthViewModel())
    }
}
