//
//  AuthenticationView.swift
//  MarketMate
//
//  Created by admin on 21/1/2026.
//
//
import SwiftUI
struct RootView: View {
    @StateObject var authViewModel = AuthViewModel()
    @State private var isShowingLogin = true
    
    var body: some View {
        Group {
            if authViewModel.isAuthenticated {
                DashBoard()
                    .environmentObject(authViewModel)
            } else {
                if isShowingLogin {
                    LoginView(authViewModel: authViewModel, showSignup: {
                        isShowingLogin = false
                    })
                } else {
                    SignUpView(authViewModel: authViewModel, showLogin: {
                        isShowingLogin = true
                    })
                }
            }
        }
        .task {
            await authViewModel.getInitialSession()
        }
    }
}
