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
    @State private var isShowingRestockSheet = false
    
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
                        Section(header: Text("Incoming Restock")) {
                            ForEach(manufacturerOrders) { order in
                                OrderRow(order: order, isCustomer: false)
                            }
                        }
                        
                        Section {
                            Button(action: { isShowingRestockSheet = true }) {
                                Label("Place New Restock Order", systemImage: "plus.cart.fill")
                                    .fontWeight(.semibold)
                            }
                            .foregroundColor(.green)
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Orders")
            .sheet(isPresented: $isShowingRestockSheet) {
                RestockCatalogView()
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

//MARK: --- NEW SUBVIEW: Individual Order Row ---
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

//MARK: --- Restock Catalog View ---
struct RestockCatalogView: View {
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""
    @State private var catalogItems = [
        CatalogItem(name: "Arabica Beans (1kg)", category: "Coffee", price: 25.00, image: "cup.and.saucer.fill"),
        CatalogItem(name: "Oat Milk (Crate)", category: "Dairy", price: 42.00, image: "drop.fill"),
        CatalogItem(name: "Paper Straws (500pk)", category: "Supplies", price: 12.50, image: "leaf.fill"),
        CatalogItem(name: "Caramel Syrup", category: "Syrups", price: 18.00, image: "bubbles.and.sparkles.fill")
    ]
    
    var totalOrderCost: Double {
        catalogItems.reduce(0) { $0 + ($1.price * Double($1.quantity)) }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                List {
                    ForEach($catalogItems) { $item in
                        if searchText.isEmpty || item.name.localizedCaseInsensitiveContains(searchText) {
                            HStack(spacing: 15) {
                                Image(systemName: item.image)
                                    .font(.title2)
                                    .foregroundColor(.green)
                                    .frame(width: 40, height: 40)
                                    .background(Color.green.opacity(0.1))
                                    .cornerRadius(8)
                                
                                VStack(alignment: .leading) {
                                    Text(item.name).font(.headline)
                                    Text("$\(String(format: "%.2f", item.price)) per unit")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                                HStack(spacing: 15) {
                                    if item.quantity > 0 {
                                        Button(action: { item.quantity -= 1 }) {
                                            Image(systemName: "minus.circle.fill")
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    Text("\(item.quantity)")
                                        .font(.body.bold())
                                        .frame(minWidth: 20)
                                    Button(action: { item.quantity += 1 }) {
                                        Image(systemName: "plus.circle.fill")
                                            .foregroundColor(.green)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
                .listStyle(.plain)
                .searchable(text: $searchText, prompt: "Search products...")
                
                if totalOrderCost > 0 {
                    VStack(spacing: 12) {
                        HStack {
                            Text("Estimated Total:")
                                .font(.headline)
                            Spacer()
                            Text("$\(String(format: "%.2f", totalOrderCost))")
                                .font(.title3.bold())
                                .foregroundColor(.green)
                        }
                        Button(action: { dismiss() }) {
                            Text("Confirm Restock Order")
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                }
            }
            .navigationTitle("Manufacturer Catalog")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    OrdersView()
}
