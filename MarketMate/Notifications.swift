//
//  Notifications.swift
//  MarketMate
//
//  Created by admin on 20/1/2026.
//
import SwiftUI

// MARK: - Model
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

// MARK: - Notification Detail View
struct NotificationDetailView: View {
    
    let notification: AppNotification
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                HStack(spacing: 15) {
                    Image(systemName: notification.type.icon)
                        .font(.largeTitle)
                        .foregroundColor(notification.type.color)
                        .padding()
                        .background(notification.type.color.opacity(0.1))
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                    
                    VStack(alignment: .leading) {
                        Text(notification.title)
                            .font(.title2.bold())
                        
                        Text(notification.timestamp)
                            .foregroundColor(.secondary)
                    }
                }
                
                Divider()
                
                Text("Message Details")
                    .font(.headline)
                
                Text(notification.details)
                    .font(.body)
                    .lineSpacing(4)
                
                Spacer()
                
                if notification.type == .stock {
                    Button("Check Inventory Level") {
                        // Navigate to inventory
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                    .frame(maxWidth: .infinity)
                }
            }
            .padding()
        }
        .navigationTitle("Alert Detail") // macOS safe
    }
}

// MARK: - Notification List View
struct NotificationView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var notifications = [
        AppNotification(title: "New Order",
                        message: "Sarah Jenkins placed an order for $125.50",
                        type: .order,
                        timestamp: "2m ago",
                        isRead: false,
                        details: "Customer: Sarah Jenkins\nTotal: $125.50\nItems: 2x Organic Coffee, 1x Honey.\nStatus: Awaiting processing."),
        
        AppNotification(title: "Low Stock Alert",
                        message: "Organic Coffee Beans are below 5 units.",
                        type: .stock,
                        timestamp: "1h ago",
                        isRead: false,
                        details: "Your 'Organic Coffee Beans' are running out. Current count: 5 units. Recommended reorder: 50 units from Global Coffee Imports."),
        
        AppNotification(title: "New Message",
                        message: "Alice Smith asked about 'Artisan Bread'.",
                        type: .message,
                        timestamp: "3h ago",
                        isRead: true,
                        details: "Alice: 'Hi! Do you have fresh loaves available for pickup today at 4 PM?'"),
        
        AppNotification(title: "System Update",
                        message: "MarketMate v2.1 is now active.",
                        type: .system,
                        timestamp: "1d ago",
                        isRead: true,
                        details: "We've optimized the dashboard and improved security protocols for your vendor account.")
    ]
    
    var body: some View {
        NavigationStack {
            
            List {
                ForEach($notifications) { $notif in
                    
                    NavigationLink(destination: NotificationDetailView(notification: notif)) {
                        
                        HStack(alignment: .top, spacing: 15) {
                            
                            ZStack(alignment: .topTrailing) {
                                
                                Image(systemName: notif.type.icon)
                                    .font(.title3)
                                    .foregroundColor(notif.type.color)
                                    .frame(width: 45, height: 45)
                                    .background(notif.type.color.opacity(0.1))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                
                                if !notif.isRead {
                                    Circle()
                                        .fill(.blue)
                                        .frame(width: 10, height: 10)
                                        .offset(x: 3, y: -3)
                                }
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                
                                HStack {
                                    Text(notif.title)
                                        .font(.headline)
                                    
                                    Spacer()
                                    
                                    Text(notif.timestamp)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                Text(notif.message)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .lineLimit(2)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                    .simultaneousGesture(TapGesture().onEnded {
                        notif.isRead = true
                    })
                }
                .onDelete(perform: deleteNotification)
            }
            
            .navigationTitle("Notifications")
            
            .toolbar {
                
                ToolbarItem {
                    Button("Done") {
                        dismiss()
                    }
                }
                
                ToolbarItem {
                    Button("Clear All") {
                        notifications.removeAll()
                    }
                    .foregroundColor(.red)
                }
            }
        }
    }
    
    func deleteNotification(at offsets: IndexSet) {
        notifications.remove(atOffsets: offsets)
    }
}

// MARK: - Preview
#Preview {
    NotificationView()
}
