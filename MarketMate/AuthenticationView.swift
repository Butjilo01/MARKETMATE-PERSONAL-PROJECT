//
//  AuthenticationView.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//

import SwiftUI
struct AuthView: View {
    @State private var isSignUpMode = true // New users see Sign Up first
    @State private var email = ""
    @State private var password = ""
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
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

                VStack(spacing: 15) {
                    TextField("Email Address", text: $email)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                        .textInputAutocapitalization(.never)
                    
                    SecureField("Password", text: $password)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(12)
                }
                .padding(.horizontal)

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

                Button(action: { isSignUpMode.toggle() }) {
                    Text(isSignUpMode ? "Already have an account? Sign In" : "New vendor? Create an Account")
                        .font(.footnote.bold())
                        .foregroundColor(.green)
                }
                
                Spacer()
            }
        }
    }
}
#Preview {
    AuthView()
}
