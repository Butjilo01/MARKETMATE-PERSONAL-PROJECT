//
//  DashBoard.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI
import Charts

struct DashBoard: View {
    // State Management
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var showAddProductSheet = false
    @State private var showScanner = false
    @State private var showFlashSaleAlert = false
    @State private var showNotifications = false
    @State private var showProfile = false
    

    // Sample 2026 Revenue Data
    let weeklySales = [
        SalesData(day: "Mon", revenue: 2100),
        SalesData(day: "Tue", revenue: 4500),
        SalesData(day: "Wed", revenue: 3200),
        SalesData(day: "Thu", revenue: 8100),
        SalesData(day: "Fri", revenue: 9500),
        SalesData(day: "Sat", revenue: 5300),
        SalesData(day: "Sun", revenue: 11000)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                // Background Layer
                Rectangle()
                    .fill(.background.secondary)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 25) {
                        
                        // --- REVENUE CARD ---
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Today's Revenue")
                                .font(.subheadline)
                                .opacity(0.8)
                            Text("$4,250.80")
                                .font(.system(size: 40, weight: .bold, design: .rounded))
                            Label("+12% vs yesterday", systemImage: "arrow.up.right")
                                .font(.caption.bold())
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(LinearGradient(colors: [.green, .mint], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .foregroundColor(.white)
                        .cornerRadius(24)
                        .shadow(color: .green.opacity(0.3), radius: 10, x: 0, y: 10)

                        // --- QUICK ACTIONS ---
                        Text("Quick Actions")
                            .font(.headline)

                        HStack(spacing: 15) {
                            Button {
                                showAddProductSheet = true
                            } label: {
                                QuickActionBtn(title: "Add Product", icon: "plus.circle.fill", color: .blue)
                            }

                            Button {
                                showScanner = true
                            } label: {
                                QuickActionBtn(title: "Scan QR", icon: "qrcode.viewfinder", color: .purple)
                            }
                            .sheet(isPresented: $showScanner) {
                                ScannerView()
                            }

                            Button {
                                showFlashSaleAlert = true
                            } label: {
                                QuickActionBtn(title: "Flash Sale", icon: "bolt.fill", color: .orange)
                            }
                        }

                        // --- ANALYTICS CHART ---
                        Text("Weekly Revenue").font(.headline)
                        Chart(weeklySales) { item in
                            AreaMark(x: .value("Day", item.day), y: .value("Revenue", item.revenue))
                                .foregroundStyle(Color.green.opacity(0.1))
                                .interpolationMethod(.monotone)
                            LineMark(x: .value("Day", item.day), y: .value("Revenue", item.revenue))
                                .foregroundStyle(.green)
                                .lineStyle(StrokeStyle(lineWidth: 3))
                                .interpolationMethod(.monotone)
                        }
                        .frame(height: 200)

                        // --- ALERTS SECTION ---
                        Text("Low Stock Alerts").font(.headline)
                        VStack(spacing: 12) {
                            AlertRow(title: "Organic Coffee Beans", stock: "5 units left", color: .red)
                            AlertRow(title: "Oat Milk 1L", stock: "12 units left", color: .orange)
                        }
                        
                        Spacer(minLength: 100)
                    }
                    .padding()
                }
            }
            .navigationTitle("MarketMate")
            // --- TOOLBAR CONFIGURATION ---
            .toolbar {
                // 👤 PROFILE ICON (LEFT SIDE)
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink(destination: ProfileDetailView()) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.title2)
                    }
                }

                // 🔔 + 🌙 RIGHT SIDE ACTIONS
                ToolbarItemGroup(placement: .topBarTrailing) {

                    // Notification Bell
                    Button {
                        showNotifications = true
                    } label: {
                        Image(systemName: "bell.badge.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.red, isDarkMode ? .white : .black)
                    }

                    // Theme Toggle
                    Button {
                        isDarkMode.toggle()
                    } label: {
                        Image(systemName: isDarkMode ? "sun.max.fill" : "moon.fill")
                    }
                }
            }

            // --- SHEET & ALERT LOGIC ---
            .sheet(isPresented: $showNotifications) {
                NotificationView() // Ensure this view exists in your project
            }
            .sheet(isPresented: $showAddProductSheet) {
                AddProductView() // Ensure this view exists in your project
            }
            .alert("Start Flash Sale?", isPresented: $showFlashSaleAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Activate", role: .none) {
                    // Logic to apply 2026 discounts
                }
            } message: {
                Text("This will notify all followers of a 20% discount for the next 2 hours.")
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

// MARK: - Subviews

struct QuickActionBtn: View {
    var title: String
    var icon: String
    var color: Color
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(color)
                .padding()
                .background(color.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 15))
            
            Text(title)
                .font(.caption.bold())
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct AlertRow: View {
    var title: String
    var stock: String
    var color: Color
    
    var body: some View {
        HStack {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundColor(color)
            
            VStack(alignment: .leading) {
                Text(title).bold()
                Text(stock)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Button("Reorder") {
                // Navigate to Manufacturer View
            }
            .buttonStyle(.borderedProminent)
            .tint(color)
            .controlSize(.small)
        }
        .padding()
        .background(.background.tertiary)
        .cornerRadius(16)
    }
}

// MARK: - Preview
#Preview {
    DashBoard()
}
