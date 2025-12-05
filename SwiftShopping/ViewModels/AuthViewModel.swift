import Foundation
import Combine

class AuthViewModel: ObservableObject {
    @Published var currentUser: User?
    @Published var isAuthenticated = false
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let storageService = StorageService.shared
    let authService = AuthenticationService.shared
    
    var biometricType: AuthenticationService.BiometricType {
        return authService.biometricType
    }
    
    init() {
        loadUser()
    }
    
    func loadUser() {
        currentUser = storageService.loadUser()
        isAuthenticated = currentUser != nil
    }
    
    func login(email: String, password: String) {
        isLoading = true
        errorMessage = nil
        
        // Simulate login - in real app, this would call an API
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            // Mock login - accept any credentials for demo
            let user = User(
                name: "Demo User",
                email: email,
                addresses: [],
                paymentMethods: [.applePay, .creditCard]
            )
            
            self.currentUser = user
            self.isAuthenticated = true
            self.storageService.saveUser(user)
            self.isLoading = false
        }
    }
    
    func loginWithBiometrics(completion: @escaping (Bool) -> Void) {
        authService.authenticate { success, error in
            if success {
                self.loadUser()
                if !self.isAuthenticated {
                    // If no user exists, create a demo user
                    let user = User(
                        name: "Demo User",
                        email: "demo@example.com",
                        addresses: [],
                        paymentMethods: [.applePay]
                    )
                    self.currentUser = user
                    self.isAuthenticated = true
                    self.storageService.saveUser(user)
                }
            }
            completion(success)
        }
    }
    
    func register(name: String, email: String, password: String) {
        isLoading = true
        errorMessage = nil
        
        // Simulate registration
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let user = User(
                name: name,
                email: email,
                addresses: [],
                paymentMethods: []
            )
            
            self.currentUser = user
            self.isAuthenticated = true
            self.storageService.saveUser(user)
            self.isLoading = false
        }
    }
    
    func logout() {
        currentUser = nil
        isAuthenticated = false
        authService.logout()
        storageService.clearUser()
    }
    
    func addAddress(_ address: Address) {
        guard var user = currentUser else { return }
        user.addresses.append(address)
        currentUser = user
        storageService.saveUser(user)
    }
    
    func toggleFavorite(productId: String) {
        guard var user = currentUser else { return }
        
        if user.favoriteProductIds.contains(productId) {
            user.favoriteProductIds.removeAll { $0 == productId }
            storageService.removeFavorite(productId)
        } else {
            user.favoriteProductIds.append(productId)
            storageService.addFavorite(productId)
        }
        
        currentUser = user
        storageService.saveUser(user)
    }
    
    func toggleWishlist(productId: String) {
        guard var user = currentUser else { return }
        
        if user.wishlistProductIds.contains(productId) {
            user.wishlistProductIds.removeAll { $0 == productId }
            storageService.removeFromWishlist(productId)
        } else {
            user.wishlistProductIds.append(productId)
            storageService.addToWishlist(productId)
        }
        
        currentUser = user
        storageService.saveUser(user)
    }
    
    func isFavorite(productId: String) -> Bool {
        return currentUser?.favoriteProductIds.contains(productId) ?? false
    }
    
    func isInWishlist(productId: String) -> Bool {
        return currentUser?.wishlistProductIds.contains(productId) ?? false
    }
}

