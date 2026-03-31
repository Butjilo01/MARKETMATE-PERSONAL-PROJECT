//
//  AuthCoordinator.swift
//  MarketMate
//
//  Created by admin on 3/27/26.
//
import SwiftUI

struct AuthCoordinatorView: View {
    @State private var isShowingLogin = false
    @StateObject private var viewModel = AuthViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                if isShowingLogin {
                    LoginView(authViewModel: viewModel, showSignup: {
                        isShowingLogin = false
                    })
                } else {
                    SignUpView(authViewModel: viewModel, showLogin: {
                        isShowingLogin = true
                    })
                }
            }
            .navigationTitle(isShowingLogin ? "Welcome Back" : "Create Account")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(isShowingLogin ? "Sign Up" : "Log In") {
                        isShowingLogin.toggle()
                    }
                }
            }
        }
    }
}
