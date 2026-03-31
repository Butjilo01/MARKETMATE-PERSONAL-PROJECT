import SwiftUI
import Supabase

struct ProfileDetailView: View {
    @ObservedObject var authViewModel: AuthViewModel
    @Environment(\.dismiss) var dismiss
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    @State private var fullName = ""
    @State private var email = ""
    @State private var phoneNumber = ""
    @State private var businessAddress = ""
    @State private var businessBio = ""
    @State private var isSaving = false
    
    var body: some View {
        Form {
            //MARK: --- HEADER ---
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
                            .background(Circle().fill(.white).frame(width: 32, height: 32))
                            .offset(x: -2, y: -2)
                    }
                    
                    VStack(spacing: 4) {
                        Text(fullName.isEmpty ? "New Vendor" : fullName)
                            .font(.title3.bold())
                        Text("Verified MarketMate Vendor")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxWidth: .infinity)
                .listRowBackground(Color.clear)
            }
            
            //MARK: --- CONTACT INFO ---
            Section(header: Text("Contact Information")) {
                LabeledContent("Full Name") {
                    TextField("Name", text: $fullName)
                        .multilineTextAlignment(.trailing)
                }
                
                LabeledContent("Email") {
                    Text(email)
                        .foregroundColor(.secondary)
                }
                
                LabeledContent("Phone") {
                    TextField("Phone", text: $phoneNumber)
                        .keyboardType(.phonePad)
                        .multilineTextAlignment(.trailing)
                }
            }
            
            //MARK: --- BUSINESS DETAILS ---
            Section(header: Text("Business Details")) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Business Bio")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    TextEditor(text: $businessBio)
                        .frame(minHeight: 100)
                }
                
                LabeledContent("Location") {
                    TextField("Address", text: $businessAddress)
                        .multilineTextAlignment(.trailing)
                }
            }
            
            //MARK: --- SAVE ACTION ---
            Section {
                Button(action: saveProfile) {
                    if isSaving {
                        ProgressView().tint(.white)
                    } else {
                        Text("Save Changes")
                            .frame(maxWidth: .infinity)
                            .fontWeight(.bold)
                    }
                }
                .disabled(isSaving)
                .listRowBackground(Color.green)
                .foregroundColor(.white)
            }
        }
        .navigationTitle("Vendor Profile")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(isDarkMode ? .dark : .light)
        .onAppear(perform: loadProfileData) // Load data when screen opens
    }
    
    // MARK: - Logic
    
    func loadProfileData() {
        
        self.email = authViewModel.currentUserEmail ?? ""
        
        Task {
            do {
                guard let userId = authViewModel.currentUserID else { return }
                
                let profile: VendorProfile = try await supabase.database
                    .from("profiles")
                    .select()
                    .eq("id", value: userId)
                    .single()
                    .execute()
                    .value
                
                self.fullName = profile.fullName
                self.phoneNumber = profile.phoneNumber
                self.businessAddress = profile.businessAddress
                self.businessBio = profile.businessBio
            } catch {
                print("No profile found yet, using defaults: \(error)")
            }
        }
    }
    
    func saveProfile() {
        guard let userId = authViewModel.session?.user.id else { return }
        isSaving = true
        
        let updatedProfile = VendorProfile(
            id: userId,
            fullName: fullName,
            email: email,
            phoneNumber: phoneNumber,
            businessAddress: businessAddress,
            businessBio: businessBio
        )
        
        Task {
            do {
                try await supabase.database
                    .from("profiles")
                    .upsert(updatedProfile)
                    .execute()
                
                isSaving = false
                dismiss()
            } catch {
                print("Error saving profile: \(error)")
                isSaving = false
            }
        }
    }
}

#Preview {
    NavigationStack {
        ProfileDetailView(authViewModel: AuthViewModel())
    }
}
