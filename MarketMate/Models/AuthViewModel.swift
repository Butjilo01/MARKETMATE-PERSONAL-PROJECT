import SwiftUI
import Supabase
import Combine

@MainActor
class AuthViewModel: ObservableObject {
    
    @Published var session: Session?
    @Published var isAuthenticated = false
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var statusMessage: String?
    
    // --- DASHBOARD PROPERTIES ---
    @Published var weeklySales: [SalesData] = []
    @Published var todayRevenue: Double = 0.0
    @Published var lowStockItems: [Product] = []
    
    var currentUserID: String? {
        session?.user.id.uuidString
    }
    
    var currentUserEmail: String? {
        session?.user.email?.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
    
    //MARK:  --- FUNCTIONS ---
    
    func fetchDashboardData() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let stats: [Transaction] = try await supabase.database
                .from("transactions")
                .select()
                .execute()
                .value
            
            let products: [Product] = try await supabase.database
                .from("products")
                .select()
                .lt("stock", value: 10)
                .execute()
                .value
            
            self.todayRevenue = stats.reduce(0) { $0 + $1.amount }
            self.lowStockItems = products
            
            if weeklySales.isEmpty {
                self.weeklySales = [
                    SalesData(day: "Mon", revenue: 2100),
                    SalesData(day: "Tue", revenue: 4500),
                    SalesData(day: "Wed", revenue: 3200),
                    SalesData(day: "Thu", revenue: 8100),
                    SalesData(day: "Fri", revenue: 9500),
                    SalesData(day: "Sat", revenue: 5300),
                    SalesData(day: "Sun", revenue: 11000)
                ]
            }
        } catch {
            self.errorMessage = "Failed to load dashboard: \(error.localizedDescription)"
        }
        isLoading = false
    }
    
    func getInitialSession() async {
        do {
            let current = try await supabase.auth.session
            self.session = current
            self.isAuthenticated = true
        } catch {
            self.session = nil
            self.isAuthenticated = false
        }
    }
    
    func signUp(email: String, password: String) async {
        self.isLoading = true
        self.errorMessage = nil
        
        do {
            let response = try await supabase.auth.signUp(email: email, password: password)
            
            // Since you turned OFF confirmation, Supabase returns a session immediately
            if let session = response.session {
                await MainActor.run {
                    self.isAuthenticated = true
                    UserDefaults.standard.set(true, forKey: "isLoggedIn")
                }
            } else {
                // This happens if confirmation is still somehow ON
                self.statusMessage = "Account created! Please check your email."
            }
        } catch {
            // This is where "User already registered" is coming from
            self.errorMessage = error.localizedDescription
        }
        self.isLoading = false
    }
    
    func signIn(email: String, password: String) async {
        self.isLoading = true
        self.errorMessage = nil // Clear old errors
        defer { self.isLoading = false }
        
        do {
            // In the new library, 'response' IS the session
            let session = try await supabase.auth.signIn(email: email, password: password)
            
            // If we reach this line, the login worked!
            await MainActor.run {
                self.isAuthenticated = true
                // Also update your AppStorage key here to be safe
                UserDefaults.standard.set(true, forKey: "isLoggedIn")
            }
        } catch {
            await MainActor.run {
                self.errorMessage = error.localizedDescription
            }
        }
    }
    func logOut() async {
        do {
            // This clears the session in the Supabase client
            try await supabase.auth.signOut()
            
            await MainActor.run {
                // 1. Clear the authentication flag
                self.isAuthenticated = false
                
                // NOTE: We don't manually clear currentUserEmail
                // because it automatically updates when the session is cleared.
                
                // 2. Flip the "Master Switch" for the App file
                withAnimation(.easeInOut) {
                    UserDefaults.standard.set(false, forKey: "isLoggedIn")
                }
            }
        } catch {
            print("Logout error: \(error.localizedDescription)")
        }
    }
    func resetPassword(email: String) async {
        isLoading = true
        do {
            try await supabase.auth.resetPasswordForEmail(email)
            statusMessage = "Check your email!"
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    // FIXED: Now inside the class scope
    func updatePassword(newPassword: String) async {
        self.isLoading = true
        self.errorMessage = nil
        
        do {
            try await supabase.auth.update(
                user: UserAttributes(password: newPassword)
            )
            self.statusMessage = "Password updated!"
            self.isLoading = false
        } catch {
            self.errorMessage = error.localizedDescription
            self.isLoading = false
        }
    }
} // <--- THIS is the end of the class

class ChatViewModel: ObservableObject {
    @Published var chatMessages: [Message] = []
    @Published var newMessage: String = ""
    
    // In a real app, you'd pass the Thread ID here to fetch from Supabase
    func loadMessages(for thread: ChatThread) {
        self.chatMessages = thread.messages
    }
    
    func sendMessage() {
        guard !newMessage.trimmingCharacters(in: .whitespaces).isEmpty else { return }
        
        let msg = Message(text: newMessage, isFromCustomer: false, timestamp: Date())
        
        // 1. Add to local UI immediately (Optimistic Update)
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            chatMessages.append(msg)
        }
        
        // 2. Clear input
        newMessage = ""
        
        // 3. Haptic Feedback
        let generator = UISelectionFeedbackGenerator()
        generator.selectionChanged()
        
        
    }
}
