//
//  AddProduct.swift
//  MarketMate
//
//  Created by admin on 20/1/2026.
//
import SwiftUI

struct AddProduct: View {
    
    @Environment(\.dismiss) private var dismiss
    
    // Form State
    @State private var productName = ""
    @State private var price: Double = 0
    @State private var stockQuantity: Double = 10
    @State private var selectedCategory = "Beverage"
    @State private var selectedIcon = "cup.and.saucer.fill"
    
    let categories = ["Beverage", "Bakery", "Dairy", "Pantry", "Artisanal", "Grocery", "Electronics"]
    let icons = ["cup.and.saucer.fill", "bagel.fill", "fuelpump.fill", "drop.fill", "leaf.fill", "takeoutbag.and.cup.and.straw.fill"]
    
    
    var body: some View {
        NavigationStack {
            Form {
                previewSection
                productDetailsSection
                inventorySection
                iconSection
                saveSection
            }
            .frame(minWidth: 400, minHeight: 600) // macOS window size
        }
    }
    
    // MARK: - Live Preview
    var previewSection: some View {
        Section("Live Preview") {
            HStack {
                Spacer()
                
                VStack(spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.green.opacity(0.1))
                            .frame(width: 80, height: 80)
                        
                        Image(systemName: selectedIcon)
                            .font(.system(size: 30))
                            .foregroundColor(.green)
                    }
                    
                    VStack(spacing: 4) {
                        Text(productName.isEmpty ? "Product Name" : productName)
                            .font(.headline)
                            .lineLimit(1)
                        
                        Text("$\(price, specifier: "%.2f")")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.1)) // macOS-safe color
                .cornerRadius(16)
                .shadow(radius: 3)
                
                Spacer()
            }
        }
    }
    
    // MARK: - Product Details
    var productDetailsSection: some View {
        Section("Product Details") {
            TextField("Product Name", text: $productName)
            HStack {
                Text("$")
                TextField("Price", value: $price, format: .number)
            }
        }
    }
    
    // MARK: - Inventory
    var inventorySection: some View {
        Section("Inventory Management") {
            Picker("Category", selection: $selectedCategory) {
                ForEach(categories, id: \.self) { category in
                    Text(category)
                }
            }
            VStack(alignment: .leading) {
                HStack {
                    Text("Initial Stock")
                    Spacer()
                    Text("\(Int(stockQuantity)) units")
                        .bold()
                        .foregroundColor(.green)
                }
                Slider(value: $stockQuantity, in: 0...500, step: 5)
                    .tint(.green)
            }
        }
    }
    
    // MARK: - Icon Selection
    var iconSection: some View {
        Section("Representing Icon") {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(icons, id: \.self) { icon in
                        Image(systemName: icon)
                            .font(.title2)
                            .padding()
                            .background(selectedIcon == icon ? Color.green : Color.gray.opacity(0.2))
                            .foregroundColor(selectedIcon == icon ? .white : .green)
                            .clipShape(Circle())
                            .onTapGesture { selectedIcon = icon }
                    }
                }
                .padding(.vertical, 5)
            }
        }
    }
    
    // MARK: - Save Button
    var saveSection: some View {
        Section {
            Button("Save to MarketMate") {
                saveProduct()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(productName.isEmpty ? Color.gray : Color.green)
            .foregroundColor(.white)
            .cornerRadius(8)
            .disabled(productName.isEmpty)
        }
    }
    
    // MARK: - Save Function
    func saveProduct() {
        print("Product Saved!")
        dismiss()
    }
}

#Preview {
    AddProduct()
}
