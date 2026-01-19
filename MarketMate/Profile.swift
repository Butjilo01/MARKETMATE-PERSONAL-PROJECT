//
//  Profile.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI
import SwiftUI

struct ProfileDetailView: View {
    @Environment(\.dismiss) var dismiss
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    // Vendor Data State
    @State private var fullName = "Butjilo Dube"
    @State private var email = "info.@marketmate.com"
    @State private var phoneNumber = "+263 712055544"
    @State private var businessAddress = "123 Market Street, Victoria Falls"
    @State private var businessBio = "Premium vendor specializing in locally sourced organic produce and artisanal goods."

    var body: some View {
        Form {
            // --- SECTION 1: INTEGRATED HEADER (Scrolls with the rest) ---
            Section {
                VStack(spacing: 15) {
                    ZStack(alignment: .bottomTrailing) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 100, height: 100)
                            .foregroundColor(.green.opacity(0.8))
                        
                        Image(systemName: "checkmark.seal.fill")
                            .resizable()
                            .frame(width: 28, height: 28)
                            .foregroundColor(.blue)
                            .background(Circle().fill(.white).frame(width: 32, height: 32))
                            .offset(x: -2, y: -2)
                    }
                    
                    VStack(spacing: 4) {
                        Text(fullName)
                            .font(.title3.bold())
                        Text("Verified MarketMate Vendor")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear) // Makes header blend into the background
            }

            // --- SECTION 2: CONTACT INFORMATION ---
            Section(header: Text("Contact Information")) {
                LabeledContent("Full Name") {
                    TextField("Full Name", text: $fullName)
                        .multilineTextAlignment(.trailing)
                }
                
                LabeledContent("Email") {
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .multilineTextAlignment(.trailing)
                }
                
                LabeledContent("Phone") {
                    TextField("Phone", text: $phoneNumber)
                        .keyboardType(.phonePad)
                        .multilineTextAlignment(.trailing)
                }
            }
            
            // --- SECTION 3: BUSINESS DETAILS ---
            Section(header: Text("Business Details")) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Business Bio")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    TextEditor(text: $businessBio)
                        .frame(minHeight: 100)
                        .font(.body)
                }
                
                LabeledContent("Location") {
                    TextField("Address", text: $businessAddress)
                        .multilineTextAlignment(.trailing)
                }
            }
            
            // --- SECTION 4: SAVE ACTION ---
            Section {
                Button(action: saveProfile) {
                    Text("Save Changes")
                        .frame(maxWidth: .infinity)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .listRowBackground(Color.green)
            }
        }
        .navigationTitle("Vendor Profile")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
    
    func saveProfile() {
        // Logic to update your 2026 database
        dismiss()
    }
}

#Preview {
    NavigationStack {
        ProfileDetailView()
    }
}
