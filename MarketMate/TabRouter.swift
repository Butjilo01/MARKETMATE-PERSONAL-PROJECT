//
//  TabRouter.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//

import SwiftUI
import Combine

final class TabRouter: ObservableObject {
    @Published var selectedTab: AppTab = .dashboard

    static let shared = TabRouter()

    private init() {}
}
