//
//  Notifications.swift
//  MarketMate
//
//  Created by admin on 20/1/2026.
//
import SwiftUI

// MARK: - Updated Detail Page
struct NotificationDetailView: View {
    let notification: AppNotification
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .center, spacing: 16) {
                    Image(systemName: notification.type.icon)
                        .font(.system(size: 50))
                        .foregroundColor(notification.type.color)
                        .padding(30)
                        .background(notification.type.color.opacity(0.1))
                        .clipShape(Circle())
                    
                    VStack(spacing: 8) {
                        Text(notification.title)
                            .font(.title.bold())
                        Text(notification.timestamp)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.top)
                
                Divider()
                
                VStack(alignment: .leading, spacing: 12) {
                    Label("Alert Message", systemImage: "info.circle")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Text(notification.details)
                        .font(.body)
                        .lineSpacing(6)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemGroupedBackground))
                        .cornerRadius(12)
                }
                
                VStack(spacing: 12) {
                    switch notification.type {
                    case .order:
                        Button(action: {
                            
                        }) {
                            Label("View Full Order", systemImage: "list.clipboard.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                        
                    case .stock:
                        Button(action: { /* Navigate to Inventory */ }) {
                            Label("Update Stock Levels", systemImage: "plus.square.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.red)
                        
                    case .message:
                        Button(action: {
                            
                        }) {
                            Label("Reply to Customer", systemImage: "arrowshape.turn.up.left.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.blue)
                        
                    case .system:
                        Button("Dismiss") { dismiss() }
                            .buttonStyle(.bordered)
                            .frame(maxWidth: .infinity)
                    }
                }
                .padding(.top, 10)
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Alert Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Main Notification View
struct NotificationView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var notifications = [
        AppNotification(title: "New Order", message: "Sarah Jenkins placed an order for $125.50", type: .order, timestamp: "2m ago", isRead: false, details: "Customer: Sarah Jenkins\nTotal: $125.50\nItems: 2x Organic Coffee, 1x Honey.\nStatus: Awaiting processing."),
        AppNotification(title: "Low Stock Alert", message: "Organic Coffee Beans are below 5 units.", type: .stock, timestamp: "1h ago", isRead: false, details: "Your 'Organic Coffee Beans' are running out. Current count: 5 units. Recommended reorder: 50 units from Global Coffee Imports."),
        AppNotification(title: "New Message", message: "Alice Smith asked about 'Artisan Bread'.", type: .message, timestamp: "3h ago", isRead: true, details: "Alice: 'Hi! Do you have fresh loaves available for pickup today at 4 PM?'"),
        AppNotification(title: "System Update", message: "MarketMate v2.1 is now active.", type: .system, timestamp: "1d ago", isRead: true, details: "Welcome to 2026. We've optimized the dashboard and improved the security protocols for your vendor account.")
    ]
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach($notifications) { $notif in
                        ZStack {
                            NavigationLink(destination: NotificationDetailView(notification: notif)) {
                                EmptyView()
                            }
                            .opacity(0)
                            
                            NotificationRow(notification: notif)
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                        .onTapGesture {
                            notif.isRead = true
                        }
                    }
                    .onDelete(perform: deleteNotification)
                } header: {
                    Text("Recent Updates")
                        .font(.subheadline.bold())
                }
            }
            .listStyle(.grouped)
            .navigationTitle("Notifications")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .fontWeight(.semibold)
                }
                ToolbarItem(placement: .topBarLeading) {
                    Menu {
                        Button(role: .destructive) { notifications.removeAll() } label: {
                            Label("Clear All", systemImage: "trash")
                        }
                        Button {
                            for i in 0..<notifications.count { notifications[i].isRead = true }
                        } label: {
                            Label("Mark All as Read", systemImage: "checkmark.circle")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
        }
    }
    
    func deleteNotification(at offsets: IndexSet) {
        notifications.remove(atOffsets: offsets)
    }
}

// MARK: - Refactored Row Component
struct NotificationRow: View {
    let notification: AppNotification
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Unread Indicator dot
            Circle()
                .fill(.blue)
                .frame(width: 8, height: 8)
                .opacity(notification.isRead ? 0 : 1)
                .padding(.top, 18)
            
            HStack(alignment: .top, spacing: 15) {
                Image(systemName: notification.type.icon)
                    .font(.title3)
                    .foregroundColor(notification.type.color)
                    .frame(width: 45, height: 45)
                    .background(notification.type.color.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(notification.title)
                            .font(.headline)
                            .foregroundColor(notification.isRead ? .primary.opacity(0.8) : .primary)
                        Spacer()
                        Text(notification.timestamp)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    Text(notification.message)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.03), radius: 5, x: 0, y: 2)
        }
    }
}

// MARK: - Previews
#Preview("Notification List") {
    NotificationView()
}

#Preview("Stock Alert Detail") {
    NavigationStack {
        NotificationDetailView(notification: AppNotification(
            title: "Low Stock Alert",
            message: "Organic Coffee Beans are below 5 units.",
            type: .stock,
            timestamp: "1h ago",
            isRead: false,
            details: "Your 'Organic Coffee Beans' are running out. Current count: 5 units. Recommended reorder: 50 units from Global Coffee Imports."
        ))
    }
}
