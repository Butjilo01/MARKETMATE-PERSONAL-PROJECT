//
//  SignupView.swift
//  MarketMate
//
//  Created by admin on 3/25/26.
import SwiftUI

struct SignUpView: View {
    @ObservedObject var authViewModel: AuthViewModel
    var showLogin: () -> Void
    
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showSuccessAlert = false
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 24) {
                Spacer()
                Color.clear.frame(height: 60)
                
                // MARK: HEADER
                VStack(spacing: 8) {
                    Text("Join MarketMate")
                        .font(.system(size: 40, weight: .bold, design: .rounded))
                    Text("Create an account to get started")
                        .foregroundColor(.secondary)
                }
                .padding(.bottom, 20)
                
                // MARK: INPUTS
                VStack(spacing: 15) {
                    TextField("Email", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .controlSize(.large)
                    
                    SecureField("Password", text: $password)
                        .textFieldStyle(.roundedBorder)
                        .controlSize(.large)
                        .textContentType(.oneTimeCode)
                    
                    SecureField("Confirm Password", text: $confirmPassword)
                        .textFieldStyle(.roundedBorder)
                        .controlSize(.large)
                        .textContentType(.oneTimeCode)
                }
                
                // MARK: VALIDATION
                VStack {
                    if password != confirmPassword && !confirmPassword.isEmpty {
                        Text("Passwords do not match")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                    if let errorMessage = authViewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                            .multilineTextAlignment(.center)
                    }
                }
                .frame(height: 40)
                
                // MARK: BUTTONS
                VStack(spacing: 16) {
                    Button(action: {
                        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                        
                        Task {
                            // FIXED: Changed .signIn to .signUp for the SignUpView
                            await authViewModel.signUp(email: email, password: password)
                            
                            if authViewModel.isAuthenticated {
                                withAnimation {
                                    UserDefaults.standard.set(true, forKey: "isLoggedIn")
                                }
                            }
                        }
                    }) {
                        if authViewModel.isLoading {
                            ProgressView().tint(.white)
                        } else {
                            Text("Create Account")
                                .bold()
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .cornerRadius(10)
                    .disabled(email.isEmpty || password.isEmpty || password != confirmPassword)
                    
                    Button(action: {
                        showLogin()
                    }) {
                        HStack(spacing: 4) {
                            Text("Already have an account?")
                                .foregroundColor(.secondary)
                            Text("Log In")
                                .bold()
                        }
                        .font(.footnote)
                    }
                }
            }
            .padding(30)
        }
        // --- ADD THESE TWO LINES TO REMOVE THE TOP BUTTONS/BAR ---
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        // -------------------------------------------------------
        .alert("Account Created", isPresented: $showSuccessAlert) {
            Button("OK") {
                authViewModel.statusMessage = nil
                showLogin()
            }
        } message: {
            Text(authViewModel.statusMessage ?? "Please check your email to verify your account.")
        }
        .onChange(of: authViewModel.statusMessage) { oldValue, newValue in
            if newValue != nil {
                showSuccessAlert = true
            }
        }
    }
}
// MARK: - Previews
#Preview("Standard Sign Up") {
    SignUpView(authViewModel: AuthViewModel(), showLogin: {})
}

#Preview("Loading State") {
    let vm = AuthViewModel()
    vm.isLoading = true
    return SignUpView(authViewModel: vm, showLogin: {})
}
