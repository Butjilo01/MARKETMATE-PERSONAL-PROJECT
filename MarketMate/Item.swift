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

// 1. Data Models for Orders
struct Order: Identifiable {
    let id: String
    let name: String
    let date: String
    let amount: Double
    let status: OrderStatus
}

enum OrderStatus: String {
    case processing = "Processing"
    case shipped = "Shipped"
    case delivered = "Delivered"
    case pending = "Pending" // For Manufacturer
    
    var color: Color {
        switch self {
        case .processing: return .orange
        case .shipped: return .blue
        case .delivered: return .green
        case .pending: return .purple
        }
    }
}

// 1. Data Model for Products
struct Product: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
    var stock: Int
    let category: String
    let imageName: String // Using System Names for this demo
}

// MARK: - Models
struct Message: Identifiable {
    let id = UUID()
    let text: String
    let isFromCustomer: Bool
    let timestamp: Date
}

struct ChatThread: Identifiable {
    let id = UUID()
    let customerName: String
    let lastMessage: String
    let productName: String    // The dynamic product name
    let productImage: String   // The dynamic product icon
    let unreadCount: Int
    var messages: [Message]
}

// 1. Data Model for Profit Analytics
struct ProfitMetric: Identifiable {
    let id = UUID()
    let month: String
    let revenue: Double
    let profit: Double
}


// MARK: - Data Model
struct SalesData: Identifiable {
    let id = UUID()
    let day: String
    let revenue: Double
}

// 1. Model for Suppliers
struct Supplier: Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let rating: Double
    let deliveryTime: String
    let icon: String
}
