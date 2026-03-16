//
//  ManufacturerCatalogueView.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//
import SwiftUI

// MARK: - Manufacturer Catalog View
struct ManufacturerCatalogView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var searchText = ""
    
    // Sample Supplier Data
    let suppliers = [
        Supplier(name: "Global Coffee Imports", category: "Beverages", rating: 4.9, deliveryTime: "1-2 Days", icon: "cup.and.saucer.fill"),
        Supplier(name: "Artisan Flour Mills", category: "Bakery", rating: 4.7, deliveryTime: "3-5 Days", icon: "leaf.fill"),
        Supplier(name: "Eco-Pack Solutions", category: "Packaging", rating: 4.8, deliveryTime: "Next Day", icon: "shippingbox.fill")
    ]

    var body: some View {
        NavigationStack {
            List {
                // Featured Partner
                Section("Featured Partner") {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "star.bubble.fill")
                                .foregroundColor(.orange)
                            Text("Top Rated Supplier 2026")
                                .font(.caption.bold())
                                .foregroundColor(.orange)
                        }
                        
                        Text("Global Coffee Imports")
                            .font(.title2.bold())
                        
                        Text("Exclusive bulk discounts available for MarketMate Premium vendors.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Button("Browse Wholesale Items") {
                            // Action
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.green)
                    }
                    .padding(.vertical, 8)
                }

                // All Suppliers
                Section("All Manufacturers") {
                    ForEach(suppliers) { supplier in
                        NavigationLink(destination: SupplierDetailView(supplier: supplier)) {
                            HStack(spacing: 15) {
                                Image(systemName: supplier.icon)
                                    .font(.title2)
                                    .foregroundColor(.green)
                                    .frame(width: 50, height: 50)
                                    .background(Color.green.opacity(0.1))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(supplier.name).font(.headline)
                                    HStack {
                                        Label("\(supplier.rating, specifier: "%.1f")", systemImage: "star.fill")
                                            .foregroundColor(.orange)
                                        Text("• \(supplier.deliveryTime)")
                                    }
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Suppliers") // ✅ macOS-safe
            .searchable(text: $searchText, prompt: "Search manufacturers...")
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

// MARK: - Supplier Detail
struct SupplierDetailView: View {
    let supplier: Supplier
    
    var body: some View {
        List {
            Section("Wholesale Catalog") {
                WholesaleItemRow(name: "Premium Arabica (10kg)", price: 120.00)
                WholesaleItemRow(name: "Dark Roast (10kg)", price: 110.00)
                WholesaleItemRow(name: "Filter Paper (500 units)", price: 45.00)
            }
        }
        .navigationTitle(supplier.name) // ✅ just use navigationTitle on macOS
    }
}

// MARK: - Wholesale Item Row
struct WholesaleItemRow: View {
    let name: String
    let price: Double
    @State private var quantity = 0
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(name).bold()
                Text("$\(price, specifier: "%.2f") per unit")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
            Stepper("\(quantity)", value: $quantity, in: 0...100)
                .labelsHidden()
            
            Button("Add") {
                // Add to Restock Cart
            }
            .buttonStyle(.bordered)
            .tint(.green)
            .disabled(quantity == 0)
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Supplier Model
struct Supplier: Identifiable {
    let id = UUID()
    var name: String
    var category: String
    var rating: Double
    var deliveryTime: String
    var icon: String
}

// MARK: - Preview
#Preview {
    ManufacturerCatalogView()
}
