//
//  Profile.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI

struct ProfileDetailView: View {
    
    @Environment(\.dismiss) var dismiss
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    // Vendor Data State
    @State private var fullName = "Butjilo Dube"
    @State private var email = "info@marketmate.com"
    @State private var phoneNumber = "+263 712055544"
    @State private var businessAddress = "123 Market Street, Victoria Falls"
    @State private var businessBio = "Premium vendor specializing in locally sourced organic produce and artisanal goods."

    var body: some View {
        
        Form {
            
            // HEADER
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
                            .background(
                                Circle()
                                    .fill(.white)
                                    .frame(width: 32, height: 32)
                            )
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
                .listRowBackground(Color.clear)
            }

            // CONTACT INFORMATION
            Section("Contact Information") {
                
                LabeledContent("Full Name") {
                    TextField("Full Name", text: $fullName)
                        .multilineTextAlignment(.trailing)
                }
                
                LabeledContent("Email") {
                    TextField("Email", text: $email)
                        .multilineTextAlignment(.trailing)
                }
                
                LabeledContent("Phone") {
                    TextField("Phone", text: $phoneNumber)
                        .multilineTextAlignment(.trailing)
                }
            }
            
            // BUSINESS DETAILS
            Section("Business Details") {
                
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
            
            // SAVE BUTTON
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
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
    
    func saveProfile() {
        dismiss()
    }
}

#Preview {
    NavigationStack {
        ProfileDetailView()
    }
}
