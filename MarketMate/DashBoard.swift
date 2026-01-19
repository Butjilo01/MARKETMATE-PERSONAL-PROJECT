//
//  DashBoard.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//

import SwiftUI
import Charts

struct SalesData: Identifiable {
    let id = UUID()
    let day: String
    let revenue: Double
}

struct DashBoard: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    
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
                Rectangle()
                    .fill(.background.secondary)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        
                       
                        VStack(alignment: .leading) {
                            Text("Today's Revenue").font(.subheadline).opacity(0.8)
                            Text("$4,250.80").font(.system(size: 40, weight: .bold, design: .rounded))
                            Label("+12% vs yesterday", systemImage: "arrow.up.right").font(.caption.bold())
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(LinearGradient(colors: [.green, .mint], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .foregroundColor(.white)
                        .cornerRadius(20)
                        .shadow(color: .green.opacity(0.3), radius: 10, x: 0, y: 10)

                        Text("Quick Actions").font(.headline)
                        HStack(spacing: 15) {
                            QuickActionBtn(title: "Add Product", icon: "plus.circle.fill", color: .blue)
                            QuickActionBtn(title: "Scan QR", icon: "qrcode.viewfinder", color: .purple)
                            QuickActionBtn(title: "Flash Sale", icon: "bolt.fill", color: .orange)
                        }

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

                        Text("Low Stock Alerts").font(.headline)
                        AlertRow(title: "Organic Coffee Beans", stock: "5 units left", color: .red)
                        AlertRow(title: "Oat Milk 1L", stock: "12 units left", color: .orange)
                        
                        Spacer(minLength: 100)
                    }
                    .padding()
                }
            }
            .navigationTitle("MarketMate")
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button(action: { isDarkMode.toggle() }) {
                        Image(systemName: isDarkMode ? "sun.max.fill" : "moon.fill")
                    }
                }
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}


struct QuickActionBtn: View {
    var title: String; var icon: String; var color: Color
    var body: some View {
        VStack {
            Image(systemName: icon).font(.title).foregroundColor(color).padding().background(color.opacity(0.1)).clipShape(RoundedRectangle(cornerRadius: 15))
            Text(title).font(.caption.bold())
        }.frame(maxWidth: .infinity)
    }
}

struct AlertRow: View {
    var title: String; var stock: String; var color: Color
    var body: some View {
        HStack {
            Image(systemName: "exclamationmark.triangle.fill").foregroundColor(color)
            VStack(alignment: .leading) {
                Text(title).bold()
                Text(stock).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Button("Reorder") {}.buttonStyle(.borderedProminent).tint(color).controlSize(.small)
        }
        .padding()
        .background(.background.tertiary)
        .cornerRadius(15)
    }
}

#Preview {
    DashBoard()
}
