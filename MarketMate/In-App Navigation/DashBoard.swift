//
//  DashBoard.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI
struct DashboardView: View {
    @AppStorage("shopName") var shopName: String = "My Shop"
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                //MARK: --- THE PROFESSIONAL HEADER ---
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(shopName.uppercased())
                            .font(.caption)
                            .fontWeight(.bold)
                            .foregroundColor(.secondary)
                            .tracking(2)
                        
                        Text("Business Overview")
                            .font(.largeTitle.bold())
                    }
                    Spacer()
                    
                    //MARK: Profile Icon / Brand Logo
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 40, height: 40)
                        .foregroundColor(.green)
                        .background(Circle().fill(.green.opacity(0.1)))
                }
                .padding(.horizontal)
                
                //MARK: --- QUICK STATS CARDS ---
                HStack(spacing: 15) {
                    StatCard(title: "Today's Sales", value: "$1,240", icon: "chart.line.uptrend.xyaxis", color: .green)
                    StatCard(title: "Active Orders", value: "12", icon: "shippingbox.fill", color: .blue)
                }
                .padding(.horizontal)
                
                //MARK: --- RECENT ACTIVITY SECTION ---
                VStack(alignment: .leading, spacing: 15) {
                    Text("Recent Activity")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    
                    VStack(spacing: 1) {
                        ActivityRow(title: "New Order", subtitle: "Sarah J. • $125.50", time: "2m ago")
                        Divider().padding(.leading, 60)
                        ActivityRow(title: "Stock Low", subtitle: "Organic Coffee Beans", time: "1h ago")
                    }
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(15)
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    DashboardView()
}
