//
//  LoginView.swift
//  MarketMate
//
//  Created by admin on 3/25/26.
//
import SwiftUI

struct LoginView: View {
    @ObservedObject var authViewModel: AuthViewModel
    var showSignup: () -> Void // Fixed: Added the missing closure
    
    @State private var email = ""
    @State private var password = ""
    @State private var showResetAlert = false
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    Spacer()
                    Color.clear.frame(height: 60)
                    
                    // MARK: --- LOGO / TITLE ---
                    VStack(spacing: 8) {
                        Text("Log In")
                            .font(.system(size: 40, weight: .bold, design: .rounded))
                        
                        Text("Welcome back to MarketMate")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom, 20)
                    
                    // MARK: --- INPUT GROUP ---
                    VStack(spacing: 16) {
                        TextField("Email", text: $email)
                            .textFieldStyle(.roundedBorder)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.emailAddress)
                            .controlSize(.large)
                        
                        VStack(spacing: 12) {
                            SecureField("Password", text: $password)
                                .textFieldStyle(.roundedBorder)
                                .controlSize(.large)
                                .textContentType(.password)
                            
                            Button("Forgot Password?") {
                                if email.isEmpty {
                                    authViewModel.errorMessage = "Please enter your email first."
                                } else {
                                    Task { await authViewModel.resetPassword(email: email) }
                                }
                            }
                            .font(.footnote)
                            .foregroundColor(.blue)
                        }
                    }
                    
                    // MARK: --- ACTION GROUP ---
                    VStack(spacing: 16) {
                        if let errorMessage = authViewModel.errorMessage {
                            Text(errorMessage)
                                .foregroundColor(.red)
                                .font(.caption)
                                .multilineTextAlignment(.center)
                        }
                        
                        Button(action: {
                            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                            
                            Task { await authViewModel.signIn(email: email, password: password) }
                        }) {
                            if authViewModel.isLoading {
                                ProgressView().tint(.white)
                            } else {
                                Text("Log In")
                                    .bold()
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 50)
                            }
                        }
                        .buttonStyle(.borderedProminent)
                        .cornerRadius(10)
                        .disabled(email.isEmpty || password.isEmpty)
                        
                        // Fixed: Changed NavigationLink to a Button that calls showSignup
                        Button(action: {
                            showSignup()
                        }) {
                            HStack(spacing: 4) {
                                Text("New here?")
                                    .foregroundColor(.secondary)
                                Text("Create Account")
                                    .bold()
                            }
                            .font(.footnote)
                        }
                    }
                }
                .padding(30)
            }
            .alert("Check Your Email", isPresented: $showResetAlert) {
                Button("OK") { authViewModel.statusMessage = nil }
            } message: {
                Text(authViewModel.statusMessage ?? "A password reset link has been sent to your email.")
            }
            .onChange(of: authViewModel.statusMessage) { oldValue, newValue in
                if let msg = newValue, msg.contains("sent") || msg.contains("Check") {
                    showResetAlert = true
                }
            }
            // Note: In your RootView flow, setting authViewModel.isAuthenticated
            // will trigger the App struct to switch to RootView automatically.
        }
    }
}

// MARK: - Previews
#Preview("Standard View") {
    // Fixed: Added empty closure to previews
    LoginView(authViewModel: AuthViewModel(), showSignup: {})
}

#Preview("Loading State") {
    let vm = AuthViewModel()
    vm.isLoading = true
    return LoginView(authViewModel: vm, showSignup: {})
}
