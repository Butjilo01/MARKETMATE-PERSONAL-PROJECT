//
//  AddProduct.swift
//  MarketMate
//
//  Created by admin on 20/1/2026.
//

import SwiftUI

struct AddProduct: View {
    @Environment(\.dismiss) var dismiss
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    @State private var productName = ""
    @State private var price: Double? = nil
    @State private var stockQuantity: Double = 10
    @State private var selectedCategory = "Beverage"
    @State private var selectedIcon = "cup.and.saucer.fill"
    
    let categories = ["Beverage", "Bakery", "Dairy", "Pantry", "Artisanal", "Grocery", "Electronics"]
    let icons = ["cup.and.saucer.fill", "bagel.fill", "fuelpump.fill", "drop.fill", "leaf.fill", "takeoutbag.appleline"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Live Preview") {
                    HStack {
                        Spacer()
                        VStack(spacing: 12) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.green.opacity(0.1))
                                    .frame(width: 80, height: 80)
                                
                                Image(systemName: selectedIcon)
                                    .font(.system(size: 30))
                                    .foregroundStyle(.green)
                            }
                            
                            VStack(spacing: 4) {
                                Text(productName.isEmpty ? "Product Name" : productName)
                                    .font(.headline)
                                    .lineLimit(1)
                                
                                Text("$\(price ?? 0.0, specifier: "%.2f")")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding()
                        .background(Color(.secondarySystemGroupedBackground))
                        .cornerRadius(16)
                        .shadow(color: .black.opacity(0.05), radius: 5)
                        Spacer()
                    }
                    .listRowBackground(Color.clear)
                }
                
                //MARK: --- SECTION 2: PRODUCT DETAILS ---
                Section("Product Details") {
                    TextField("Product Name", text: $productName)
                    
                    HStack {
                        Text("$")
                        TextField("Price", value: $price, format: .number)
                            .keyboardType(.decimalPad)
                    }
                }
                
                //MARK: --- SECTION 3: INVENTORY LOGIC ---
                Section("Inventory Management") {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(categories, id: \.self) { Text($0) }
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
                
                //MARK: --- SECTION 4: ICON SELECTION ---
                Section("Representing Icon") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15) {
                            ForEach(icons, id: \.self) { icon in
                                Image(systemName: icon)
                                    .font(.title2)
                                    .padding()
                                    .background(selectedIcon == icon ? Color.green : Color(.systemGray6))
                                    .foregroundColor(selectedIcon == icon ? .white : .green)
                                    .clipShape(Circle())
                                    .onTapGesture { selectedIcon = icon }
                            }
                        }
                        .padding(.vertical, 5)
                    }
                }
                
                //MARK: --- SECTION 5: SAVE BUTTON ---
                Section {
                    Button(action: saveProduct) {
                        Text("Save to MarketMate")
                            .frame(maxWidth: .infinity)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                    .listRowBackground(productName.isEmpty || price == nil ? Color.gray : Color.green)
                    .disabled(productName.isEmpty || price == nil)
                }
            }
            .navigationTitle("Add New Product")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                //                ToolbarItem(placement: .topBarLeading) {
                //                    Button("Cancel") { dismiss() }
                //                }
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
    
    func saveProduct() {
        print("Product Saved!")
        dismiss()
    }
}

#Preview {
    AddProduct()
}
