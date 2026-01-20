//
//  ChangePassword.swift
//  MarketMate
//
//  Created by admin on 19/1/2026.
//
import SwiftUI

struct ChangePasswordView: View {
    @Environment(\.dismiss) var dismiss
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""
    @State private var isSaving = false
    @State private var showAlert = false
    
    private var passwordStrength: Double {
        if newPassword.isEmpty { return 0 }
        var strength: Double = 0.2
        if newPassword.count >= 8 { strength += 0.3 }
        if newPassword.contains(where: { $0.isUppercase }) { strength += 0.2 }
        if newPassword.contains(where: { $0.isNumber }) { strength += 0.3 }
        return strength
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                
                VStack(spacing: 8) {
                    Image(systemName: "lock.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)
                    
                    Text("Secure Your Account")
                        .font(.title2.bold())
                    
                    Text("Your new password must be at least 8 characters long and include a number.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }
                .padding(.top, 20)
                
                VStack(spacing: 15) {
                    SecureField("Current Password", text: $currentPassword)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        SecureField("New Password", text: $newPassword)
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(12)
                        
                        HStack {
                            ProgressView(value: passwordStrength)
                                .tint(strengthColor)
                                .frame(height: 6)
                            Text(strengthLabel)
                                .font(.caption2.bold())
                                .foregroundColor(strengthColor)
                        }
                        .padding(.horizontal, 5)
                    }
                    
                    SecureField("Confirm New Password", text: $confirmPassword)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                }
                .padding(.horizontal)

                Button(action: savePassword) {
                    HStack {
                        if isSaving {
                            ProgressView().tint(.white)
                        } else {
                            Text("Update Password")
                                .fontWeight(.bold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isFormValid ? Color.green : Color.gray.opacity(0.5))
                    .foregroundColor(.white)
                    .cornerRadius(15)
                }
                .disabled(!isFormValid || isSaving)
                .padding(.horizontal)
                .padding(.top, 10)

                Spacer()
            }
//            .navigationTitle("Change Password")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
            .alert("Success", isPresented: $showAlert) {
                Button("OK") { dismiss() }
            } message: {
                Text("Your password has been successfully updated.")
            }
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
    
    private var isFormValid: Bool {
        !currentPassword.isEmpty &&
        newPassword.count >= 8 &&
        newPassword == confirmPassword
    }
    
    private var strengthColor: Color {
        if passwordStrength < 0.5 { return .red }
        if passwordStrength < 0.8 { return .orange }
        return .green
    }
    
    private var strengthLabel: String {
        if passwordStrength < 0.5 { return "WEAK" }
        if passwordStrength < 0.8 { return "FAIR" }
        return "STRONG"
    }

    private func savePassword() {
        isSaving = true
        // Simulate a network request
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isSaving = false
            showAlert = true
        }
    }
}

#Preview {
    ChangePasswordView()
}
