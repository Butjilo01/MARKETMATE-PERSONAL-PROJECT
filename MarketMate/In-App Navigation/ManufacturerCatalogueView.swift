//
//  ManufacturerCatalogueView.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//


import SwiftUI
struct ManufacturerCatalogView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var searchText = ""
    
    let suppliers = [
        Supplier(name: "Global Coffee Imports", category: "Beverages", rating: 4.9, deliveryTime: "1-2 Days", icon: "cup.and.saucer.fill"),
        Supplier(name: "Artisan Flour Mills", category: "Bakery", rating: 4.7, deliveryTime: "3-5 Days", icon: "leaf.fill"),
        Supplier(name: "Eco-Pack Solutions", category: "Packaging", rating: 4.8, deliveryTime: "Next Day", icon: "shippingbox.fill")
    ]
    
    var filteredSuppliers: [Supplier] {
        if searchText.isEmpty {
            return suppliers
        } else {
            return suppliers.filter { $0.name.localizedCaseInsensitiveContains(searchText) || $0.category.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                //MARK: FEATURED SECTION
                if searchText.isEmpty {
                    Section("Featured Partner") {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "star.bubble.fill")
                                    .foregroundStyle(.orange)
                                Text("Top Rated Supplier 2026")
                                    .font(.caption.bold())
                                    .foregroundColor(.orange)
                            }
                            
                            Text("Global Coffee Imports")
                                .font(.title2.bold())
                            
                            Text("Exclusive bulk discounts available for MarketMate Premium vendors.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            
                            NavigationLink(destination: SupplierDetailView(supplier: suppliers[0])) {
                                Text("Browse Wholesale Items")
                                    .fontWeight(.bold)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.green)
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.vertical, 8)
                    }
                }
                
                //MARK: MAIN LIST
                Section(searchText.isEmpty ? "All Manufacturers" : "Search Results") {
                    ForEach(filteredSuppliers) { supplier in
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
                                            .foregroundStyle(.orange)
                                        Text("• \(supplier.category)")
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
            .navigationTitle("Suppliers")
            .searchable(text: $searchText, prompt: "Search items or brands...")
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
}

#Preview {
    ManufacturerCatalogView()
}
