//
//  InventoryManagement.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI

// MARK: - Inventory View
struct InventoryView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var searchText = ""
    @State private var showAddProduct = false
    @State private var selectedCategory = "All"
    
    let categories = ["All", "Beverage", "Bakery", "Dairy", "Pantry"]
    
    // Sample Data
    @State private var products = [
        Product(name: "Organic Coffee", price: 15.00, stock: 5, category: "Beverage", imageName: "cup.and.saucer.fill"),
        Product(name: "Artisan Bread", price: 4.50, stock: 25, category: "Bakery", imageName: "bagel.fill"),
        Product(name: "Local Honey", price: 12.00, stock: 3, category: "Pantry", imageName: "drop.fill"),
        Product(name: "Dairy Milk 1L", price: 3.20, stock: 50, category: "Dairy", imageName: "fuelpump.fill")
    ]
    
    var filteredProducts: [Product] {
        products.filter { product in
            (selectedCategory == "All" || product.category == selectedCategory) &&
            (searchText.isEmpty || product.name.localizedCaseInsensitiveContains(searchText))
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Category Filter
                categoryPicker
                
                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: 16)], spacing: 16) {
                        ForEach(filteredProducts) { product in
                            InventoryCard(product: product)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Inventory")
            .background(Color.gray.opacity(0.05)) // ✅ macOS-safe background
            .searchable(text: $searchText)
            .toolbar {
                Button { showAddProduct.toggle() } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundColor(.green)
                }
            }
            .sheet(isPresented: $showAddProduct) {
                AddProductView()
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
    
    private var categoryPicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(categories, id: \.self) { cat in
                    Button { selectedCategory = cat } label: {
                        Text(cat)
                            .font(.subheadline.bold())
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(selectedCategory == cat ? Color.green : Color.gray.opacity(0.2))
                            .foregroundColor(selectedCategory == cat ? .white : .primary)
                            .clipShape(Capsule())
                    }
                }
            }
            .padding()
        }
    }
}

// MARK: - Inventory Card
struct InventoryCard: View {
    let product: Product
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.green.opacity(0.1))
                
                Image(systemName: product.imageName)
                    .font(.system(size: 32))
                    .foregroundColor(.green)
            }
            .frame(height: 100)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.headline)
                    .lineLimit(1)
                
                Text("$\(product.price, specifier: "%.2f")")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 6) {
                    Circle()
                        .fill(product.stock < 10 ? .red : .green)
                        .frame(width: 8, height: 8)
                    
                    Text("\(product.stock) units")
                        .font(.caption2.bold())
                        .foregroundColor(product.stock < 10 ? .red : .secondary)
                }
                .padding(.top, 4)
            }
        }
        .padding(12)
        .background(Color.gray.opacity(0.1)) // ✅ macOS-safe
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.03), radius: 8, x: 0, y: 4)
    }
}

// MARK: - Add Product View
struct AddProductView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var price = ""
    @State private var stock = ""
    @State private var category = "Beverage"
    
    let categories = ["Beverage", "Bakery", "Dairy", "Pantry"]

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Product Details")) {
                    TextField("Product Name", text: $name)
                    
                    HStack {
                        Text("$")
                        TextField("Price", text: $price)
                    }
                    
                    TextField("Current Stock", text: $stock)
                }
                
                Section(header: Text("Categorization")) {
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { cat in
                            Text(cat)
                        }
                    }
                }
                
                Section {
                    Button(action: saveProduct) {
                        Text("Add to Inventory")
                            .frame(maxWidth: .infinity)
                            .fontWeight(.bold)
                    }
                    .tint(.green)
                    .buttonStyle(.borderedProminent)
                    .disabled(name.isEmpty || price.isEmpty || stock.isEmpty)
                }
            }
            .navigationTitle("New Product")
            .toolbar {
                ToolbarItem {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
    
    func saveProduct() {
        print("Saving \(name)...")
        dismiss()
    }
}

// MARK: - Preview
#Preview {
    InventoryView()
}
