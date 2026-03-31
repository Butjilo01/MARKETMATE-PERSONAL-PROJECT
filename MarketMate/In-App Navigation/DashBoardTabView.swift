//
//  DashBoardTabView.swift
//  MarketMate
//
//  Created by admin on 3/27/26.
//
import SwiftUI

struct DashBoard: View {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var chatViewModel = ChatViewModel()
    
    var body: some View {
        TabView {
            //MARK: --- TAB 1: HOME ---
            NavigationStack {
                DashboardView()
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            
            //MARK: --- TAB 2: STOCK ---
            NavigationStack {
                // Use the existing authViewModel here!
                InventoryView(authViewModel: authViewModel)
            }
            .tabItem {
                Label("Stock", systemImage: "shippingbox.fill")
            }
            
            //MARK: --- TAB 3: CHAT ---
            NavigationStack {
                // Change this to your LIST of chats, not a single message view
                ChatListView()
                    .environmentObject(chatViewModel)
            }
            .tabItem {
                Label("Chat", systemImage: "bubble.left.and.bubble.right.fill")
            }
            
            //MARK: --- TAB 4: ORDERS ---
            NavigationStack {
                OrdersView()
            }
            .tabItem {
                Label("Orders", systemImage: "list.clipboard.fill")
            }
            
            //MARK: --- TAB 5: ALERTS ---
            NotificationView()
                .tabItem {
                    Label("Alerts", systemImage: "bell.fill")
                }
            
            // --- TAB 6: SETTINGS ---
            NavigationStack {
                SettingsView(authViewModel: authViewModel)
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
        }
        .accentColor(.green)
    }
}
#Preview {
    DashBoard()
}
