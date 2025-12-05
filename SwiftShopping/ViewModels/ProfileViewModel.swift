import Foundation
import Combine

class ProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var favoriteProducts: [Product] = []
    @Published var wishlistProducts: [Product] = []
    @Published var isLoading = false
    
    private var authViewModel: AuthViewModel?
    private let dataService = DataService.shared
    private let storageService = StorageService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        // Will be set via setAuthViewModel
    }
    
    func setAuthViewModel(_ authViewModel: AuthViewModel) {
        self.authViewModel = authViewModel
        
        authViewModel.$currentUser
            .sink { [weak self] user in
                self?.user = user
                self?.loadFavoriteProducts()
                self?.loadWishlistProducts()
            }
            .store(in: &cancellables)
        
        loadUser()
    }
    
    func loadUser() {
        user = authViewModel?.currentUser
        loadFavoriteProducts()
        loadWishlistProducts()
    }
    
    func loadFavoriteProducts() {
        guard let user = user else {
            favoriteProducts = []
            return
        }
        
        favoriteProducts = user.favoriteProductIds.compactMap { productId in
            dataService.getProduct(byId: productId)
        }
    }
    
    func loadWishlistProducts() {
        guard let user = user else {
            wishlistProducts = []
            return
        }
        
        wishlistProducts = user.wishlistProductIds.compactMap { productId in
            dataService.getProduct(byId: productId)
        }
    }
    
    func updateProfile(name: String, email: String) {
        guard var user = user, let authViewModel = authViewModel else { return }
        user.name = name
        user.email = email
        self.user = user
        authViewModel.currentUser = user
        storageService.saveUser(user)
    }
    
    func addAddress(_ address: Address) {
        authViewModel?.addAddress(address)
        loadUser()
    }
    
    func removeAddress(_ address: Address) {
        guard var user = user, let authViewModel = authViewModel else { return }
        user.addresses.removeAll { $0 == address }
        self.user = user
        authViewModel.currentUser = user
        storageService.saveUser(user)
    }
}

