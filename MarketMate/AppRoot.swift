//
//  AppRoot.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//

import SwiftUI

struct AppRootView: View {
    @ObservedObject private var router = TabRouter.shared

    var body: some View {
        TabView(selection: $router.selectedTab) {

            DashBoard()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(AppTab.dashboard)

            InventoryView()
                .tabItem {
                    Label("Inventory", systemImage: "archivebox.fill")
                }
                .tag(AppTab.inventory)

            OrdersView()
                .tabItem {
                    Label("Orders", systemImage: "cart.fill")
                }
                .tag(AppTab.orders)

            ChatView()
                .tabItem {
                    Label("Chat", systemImage: "message.fill")
                }
                .tag(AppTab.chat)

            AnalyticsView()
                .tabItem {
                    Label("Analytics", systemImage: "chart.line.uptrend.xyaxis")
                }
                .tag(AppTab.analytics)

            ManufacturerCatalogView()
                .tabItem {
                    Label("Catalogue", systemImage: "shippingbox.fill")
                }
                .tag(AppTab.catalogue)

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(AppTab.settings)
        }
        .tint(.green)
    }
}

#Preview {
    AppRootView()
}

