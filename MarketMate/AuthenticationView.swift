//
//  AuthenticationView.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//
import SwiftUI

struct AuthView: View {
    @State private var isSignUpMode = true
    @State private var email = ""
    @State private var password = ""
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                // Logo & Titles
                VStack(spacing: 10) {
                    Image(systemName: "leaf.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)
                    
                    Text(isSignUpMode ? "Create Account" : "Welcome Back")
                        .font(.largeTitle.bold())
                    
                    Text(isSignUpMode ? "Join MarketMate to start selling" : "Sign in to manage your business")
                        .foregroundColor(.secondary)
                }
                .padding(.top, 50)

                // Input Fields
                VStack(spacing: 15) {
                    TextField("Email Address", text: $email)
                        .padding()
                        .background(Color.gray.opacity(0.1)) // macOS-safe
                        .cornerRadius(12)
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .background(Color.gray.opacity(0.1)) // macOS-safe
                        .cornerRadius(12)
                }
                .padding(.horizontal)

                // Sign In / Sign Up Button
                Button(action: {
                    withAnimation { isLoggedIn = true }
                }) {
                    Text(isSignUpMode ? "Sign Up" : "Sign In")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }
                .padding(.horizontal)

                // Toggle Mode Button
                Button(action: { isSignUpMode.toggle() }) {
                    Text(isSignUpMode ? "Already have an account? Sign In" : "New vendor? Create an Account")
                        .font(.footnote.bold())
                        .foregroundColor(.green)
                }
                
                Spacer()
            }
            .frame(minWidth: 400, minHeight: 500) // macOS window size
        }
    }
}

#Preview {
    AuthView()
}
