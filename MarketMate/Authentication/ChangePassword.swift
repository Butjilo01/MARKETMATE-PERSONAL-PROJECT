import SwiftUI

struct ChangePasswordView: View {
    @ObservedObject var authViewModel: AuthViewModel
    @Environment(\.dismiss) var dismiss
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""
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
        VStack(spacing: 25) {
            
            //MARK: --- HEADER ---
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
            
            //MARK: --- INPUT FIELDS ---
            VStack(spacing: 15) {
                // 1. Current Password
                SecureField("Current Password", text: $currentPassword)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(12)
                    .textContentType(.password) // Tells iOS this is for passwords
                
                // 2. New Password Group
                VStack(alignment: .leading, spacing: 8) {
                    SecureField("New Password", text: $newPassword)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                        .textContentType(.newPassword)
                    
                    // Only shows strength if they've started typing
                    if !newPassword.isEmpty {
                        HStack {
                            ProgressView(value: passwordStrength)
                                .tint(strengthColor)
                                .frame(height: 6)
                                .animation(.spring, value: passwordStrength) // Smooth bar movement
                            
                            Text(strengthLabel)
                                .font(.caption2.bold())
                                .foregroundColor(strengthColor)
                        }
                        .padding(.horizontal, 5)
                        .transition(.opacity) // Fades in smoothly
                    }
                }
                
                // 3. Confirm Password Group
                VStack(alignment: .leading, spacing: 4) {
                    SecureField("Confirm New Password", text: $confirmPassword)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                    
                    
                    if !confirmPassword.isEmpty && newPassword != confirmPassword {
                        Text("Passwords do not match")
                            .font(.caption)
                            .foregroundColor(.red)
                            .padding(.horizontal, 5)
                    }
                }
            }
            .animation(.default, value: newPassword)
            .padding(.horizontal)
            
            //MARK: --- ERROR MESSAGE DISPLAY ---
            if let errorMessage = authViewModel.errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            //MARK: --- UPDATE BUTTON ---
            Button(action: savePassword) {
                HStack {
                    if authViewModel.isLoading {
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
            .disabled(!isFormValid || authViewModel.isLoading)
            .padding(.horizontal)
            .padding(.top, 10)
            
            Spacer()
        }
        .navigationTitle("Change Password")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(isDarkMode ? .dark : .light)
        .alert("Success", isPresented: $showAlert) {
            Button("OK") { dismiss() }
        } message: {
            Text("Your password has been successfully updated.")
        }
    }
    
    // MARK: - Helper Properties
    
    private var isFormValid: Bool {
        // currentPassword.isEmpty check is optional depending on your security preference
        newPassword.count >= 8 &&
        newPassword == confirmPassword &&
        newPassword.contains(where: { $0.isNumber })
    }
    private var strengthColor: Color {
        if newPassword.isEmpty { return .secondary.opacity(0.3) }
        
        if passwordStrength < 0.5 { return .red }
        if passwordStrength < 0.8 { return .orange }
        return .green
    }
    
    private var strengthLabel: String {
        if newPassword.isEmpty { return "" }
        
        if passwordStrength < 0.5 { return "WEAK" }
        if passwordStrength < 0.8 { return "FAIR" }
        return "STRONG"
    }
    
    // MARK: - Functional Logic
    
    private func savePassword() {
        Task {
            // CORRECT: No '$' sign, just call the function directly
            await authViewModel.updatePassword(newPassword: newPassword)
            
            if authViewModel.errorMessage == nil {
                showAlert = true
            }
        }
    }}

// MARK: - Preview
#Preview {
    NavigationStack {
        ChangePasswordView(authViewModel: AuthViewModel())
    }
}
