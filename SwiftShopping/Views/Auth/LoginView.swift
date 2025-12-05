import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var email = ""
    @State private var password = ""
    @FocusState private var focusedField: Field?
    
    enum Field {
        case email, password
    }
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Welcome Back")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Sign in to continue shopping")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            VStack(spacing: 16) {
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .focused($focusedField, equals: .email)
                
                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                    .focused($focusedField, equals: .password)
                
                PrimaryButton(title: "Sign In", action: {
                    hideKeyboard()
                    authViewModel.login(email: email, password: password)
                }, isLoading: authViewModel.isLoading)
                
                if authViewModel.errorMessage != nil {
                    Text(authViewModel.errorMessage ?? "")
                        .font(.caption)
                        .foregroundColor(.red)
                }
            }
            .padding(.horizontal)
            
            Divider()
                .padding(.vertical)
            
            if authViewModel.authService.biometricType != .none {
                Button(action: {
                    authViewModel.loginWithBiometrics { success in
                        if !success {
                            // Handle error
                        }
                    }
                }) {
                    HStack {
                        Image(systemName: authViewModel.authService.biometricType == .faceID ? "faceid" : "touchid")
                        Text("Sign in with \(authViewModel.authService.biometricType == .faceID ? "Face ID" : "Touch ID")")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(uiColor: .secondarySystemBackground))
                    .cornerRadius(AppConstants.CornerRadius.medium)
                }
                .padding(.horizontal)
            }
            
            Spacer()
        }
        .padding()
    }
}


