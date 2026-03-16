//
//  Orders.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI

struct OrdersView: View {
    
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var selectedTab = 0
    
    let customerOrders = [
        Order(id: "#MM-1024", name: "Sarah Jenkins", date: "Today, 10:45 AM", amount: 125.50, status: .processing),
        Order(id: "#MM-1023", name: "Michael Chen", date: "Today, 08:30 AM", amount: 45.00, status: .delivered),
        Order(id: "#MM-1022", name: "Thandi Dube", date: "Yesterday", amount: 890.00, status: .shipped)
    ]
    
    let manufacturerOrders = [
        Order(id: "#PO-9901", name: "Global Coffee Imports", date: "Jan 18, 2026", amount: 1200.00, status: .shipped),
        Order(id: "#PO-9855", name: "Organic Dairy Co.", date: "Jan 15, 2026", amount: 450.00, status: .pending)
    ]

    var body: some View {
        
        NavigationStack {
            
            VStack {
                
                Picker("Order Type", selection: $selectedTab) {
                    Text("Customer").tag(0)
                    Text("Manufacturer").tag(1)
                }
                .pickerStyle(.segmented)
                .padding()

                List {
                    
                    if selectedTab == 0 {
                        
                        ForEach(customerOrders) { order in
                            OrderRow(order: order, isCustomer: true)
                        }
                        
                    } else {
                        
                        Section("Incoming Restock") {
                            ForEach(manufacturerOrders) { order in
                                OrderRow(order: order, isCustomer: false)
                            }
                        }
                        
                        Section {
                            Button {
                                
                            } label: {
                                Label("Place New Restock Order", systemImage: "plus.cart.fill")
                                    .fontWeight(.semibold)
                            }
                            .foregroundColor(.green)
                        }
                    }
                }
                .listStyle(.automatic)
            }
            .navigationTitle("Orders")
            .toolbar {
                
                ToolbarItem(placement: .automatic) {
                    Button {
                        
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                    }
                }
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

struct OrderRow: View {
    
    let order: Order
    let isCustomer: Bool
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 10) {
            
            HStack {
                
                Text(order.id)
                    .font(.caption.monospaced())
                    .fontWeight(.bold)
                    .padding(5)
                    .background(Color.secondary.opacity(0.2))
                    .cornerRadius(5)
                
                Spacer()
                
                Text(order.status.rawValue)
                    .font(.caption2.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(order.status.color.opacity(0.1))
                    .foregroundColor(order.status.color)
                    .clipShape(Capsule())
            }
            
            HStack(alignment: .bottom) {
                
                VStack(alignment: .leading, spacing: 4) {
                    
                    Text(order.name)
                        .font(.headline)
                    
                    Text(order.date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Text("$\(String(format: "%.2f", order.amount))")
                    .font(.title3.bold())
                    .foregroundColor(isCustomer ? .primary : .red)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    OrdersView()
}
