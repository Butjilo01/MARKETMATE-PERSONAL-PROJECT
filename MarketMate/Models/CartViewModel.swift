//
//  CartViewModel.swift
//  MarketMate
//
//  Created by admin on 3/26/26.
//

import Foundation
import Supabase
import Combine

@MainActor
class CartViewModel: ObservableObject {
    @Published var isSaving = false
    @Published var alertMessage: String?
    @Published var showAlert = false
    
    func addWholesaleItem(name: String, quantity: Int, price: Double, supplier: String) async {
        isSaving = true
        
        // Get the current user's ID from Supabase Auth
        guard let userId = try? await supabase.auth.session.user.id else {
            self.alertMessage = "You must be logged in to order."
            self.showAlert = true
            isSaving = false
            return
        }
        
        // Inside CartViewModel.swift
        let orderData: [String: AnyJSON] = [
            "item_name": .string(name),
            "quanity": .integer(quantity),         // Matches typo in your screenshot
            "price_per_unit": .double(price),
            "supplier_name": .string(supplier),
            "user id": .string(userId.uuidString)  // Matches space in your screenshot
        ]
        
        do {
            try await supabase.database
                .from("Restock Orders") // Matches table name with space
                .insert(orderData)
                .execute()
            
            self.alertMessage = "Added \(quantity)x \(name) to your restock list!"
            self.showAlert = true
        } catch {
            self.alertMessage = "Error saving: \(error.localizedDescription)"
            self.showAlert = true
        }
        
        isSaving = false
    }
}
