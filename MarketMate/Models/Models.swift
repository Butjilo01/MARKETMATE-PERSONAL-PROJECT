//
//  Item.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//

import Foundation
import SwiftData
import SwiftUI

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}

// MARK: - Models
struct ChatThread: Identifiable {
    let id = UUID()
    let customerName: String
    let lastMessage: String
    let productName: String
    let productImage: String
    let unreadCount: Int
    var messages: [Message]
}

struct Message: Identifiable, Equatable {
    let id = UUID()
    let text: String
    let isFromCustomer: Bool
    let timestamp: Date
}

// 1. Data Model for Profit Analytics
struct ProfitMetric: Identifiable {
    let id = UUID()
    let month: String
    let revenue: Double
    let profit: Double
}


// MARK: - Data Model
struct Supplier: Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let rating: Double
    let deliveryTime: String
    let icon: String
}
struct SalesData: Identifiable {
    let id = UUID()
    let day: String
    let revenue: Double
}

struct Transaction: Codable, Identifiable {
    let id: Int
    let amount: Double
    let created_at: Date
}

struct Product: Codable, Identifiable {
    var id: Int? // Optional because Supabase generates this for new items
    var name: String
    var price: Double
    var stock: Int
    var category: String
    var imageName: String
    
    init(id: Int? = nil, name: String, price: Double, stock: Int, category: String, imageName: String) {
        self.id = id
        self.name = name
        self.price = price
        self.stock = stock
        self.category = category
        self.imageName = imageName
    }
}
//MARK: Vendor Profile
struct VendorProfile: Codable {
    let id: UUID
    var fullName: String
    var email: String
    var phoneNumber: String
    var businessAddress: String
    var businessBio: String
    
    enum CodingKeys: String, CodingKey {
        case id, email
        case fullName = "full_name"
        case phoneNumber = "phone_number"
        case businessAddress = "business_address"
        case businessBio = "business_bio"
    }
}

// --- Models ---
struct CatalogItem: Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let price: Double
    let image: String
    var quantity: Int = 0
}

struct Order: Identifiable {
    let id: String
    let name: String
    let date: String
    let amount: Double
    let status: OrderStatus
}

enum OrderStatus: String {
    case processing = "Processing"
    case delivered = "Delivered"
    case shipped = "Shipped"
    case pending = "Pending"
    
    var color: Color {
        switch self {
        case .processing: return .blue
        case .delivered: return .green
        case .shipped: return .purple
        case .pending: return .orange
        }
    }
}

struct AppNotification: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let type: NotificationType
    let timestamp: String
    var isRead: Bool
    let details: String
}

enum NotificationType {
    case order, stock, message, system
    
    var icon: String {
        switch self {
        case .order: return "cart.fill.badge.plus"
        case .stock: return "exclamationmark.triangle.fill"
        case .message: return "bubble.left.and.exclamationmark.fill"
        case .system: return "gearshape.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .order: return .green
        case .stock: return .red
        case .message: return .blue
        case .system: return .gray
        }
    }
}

struct SupplierDetailView: View {
    let supplier: Supplier
    @State private var showingOrderAlert = false
    
    var body: some View {
        List {
            Section(header: Text("Wholesale Catalog"), footer: Text("Minimum order quantities apply to wholesale pricing.")) {
                WholesaleItemRow(name: "Premium Arabica (10kg)", price: 120.00, supplierName: supplier.name)
                WholesaleItemRow(name: "Dark Roast (10kg)", price: 110.00, supplierName: supplier.name)
                WholesaleItemRow(name: "Filter Paper (500 units)", price: 45.00, supplierName: supplier.name)
            }
            
            Section {
                Button(action: { showingOrderAlert = true }) {
                    Text("View Restock Cart")
                        .frame(maxWidth: .infinity)
                        .fontWeight(.bold)
                }
                .tint(.blue)
                .buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle(supplier.name)
        .alert("Order Started", isPresented: $showingOrderAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Items added to your restock list. You can finalize the purchase in the Inventory tab.")
        }
    }
}
struct WholesaleItemRow: View {
    let name: String
    let price: Double
    let supplierName: String
    
    @StateObject private var cartVM = CartViewModel()
    @State private var quantity = 0
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(name).bold()
                Text("$\(price, specifier: "%.2f") per unit")
                    .font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            
            if cartVM.isSaving {
                ProgressView()
            } else {
                Stepper("\(quantity)", value: $quantity, in: 0...100)
                    .labelsHidden()
                
                Button("Add") {
                    Task {
                        await cartVM.addWholesaleItem(
                            name: name,
                            quantity: quantity,
                            price: price,
                            supplier: supplierName
                        )
                        if !cartVM.showAlert { quantity = 0 }
                    }
                }
                .buttonStyle(.bordered)
                .tint(.green)
                .disabled(quantity == 0)
            }
        }
        .padding(.vertical, 4)
        .alert(cartVM.alertMessage ?? "Done", isPresented: $cartVM.showAlert) {
            Button("OK", role: .cancel) { }
        }
    }
}

// MARK: - Reusable Professional Components (Dashboard)

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .font(.title2)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.title2.bold())
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}

struct ActivityRow: View {
    let title: String
    let subtitle: String
    let time: String
    
    var body: some View {
        HStack(spacing: 15) {
            Circle()
                .fill(.green.opacity(0.1))
                .frame(width: 35, height: 35)
                .overlay(Image(systemName: "arrow.up.right").font(.caption).foregroundColor(.green))
            
            VStack(alignment: .leading) {
                Text(title).font(.subheadline.bold())
                Text(subtitle).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            Text(time).font(.caption2).foregroundColor(.secondary)
        }
        .padding()
    }
}

// MARK: - Subviews Analytics Page
struct ProductRankingRow: View {
    let rank: Int
    let name: String
    let sales: Int
    let trend: String
    
    var body: some View {
        HStack {
            Text("\(rank)")
                .font(.headline)
                .foregroundColor(.secondary)
                .frame(width: 25)
            
            VStack(alignment: .leading) {
                Text(name).bold()
                Text("\(sales) units sold")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text(trend)
                .font(.caption.bold())
                .foregroundColor(trend.contains("+") ? .green : .red)
        }
    }
}
