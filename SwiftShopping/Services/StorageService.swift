import Foundation

class StorageService {
    static let shared = StorageService()
    
    private let userDefaults = UserDefaults.standard
    private let cartKey = "shopping_cart"
    private let userKey = "current_user"
    private let favoritesKey = "favorite_products"
    private let wishlistKey = "wishlist_products"
    private let ordersKey = "user_orders"
    
    private init() {}
    
    // Cart storage
    func saveCart(_ items: [CartItem]) {
        if let encoded = try? JSONEncoder().encode(items) {
            userDefaults.set(encoded, forKey: cartKey)
        }
    }
    
    func loadCart() -> [CartItem] {
        guard let data = userDefaults.data(forKey: cartKey),
              let decoded = try? JSONDecoder().decode([CartItem].self, from: data) else {
            return []
        }
        return decoded
    }
    
    func clearCart() {
        userDefaults.removeObject(forKey: cartKey)
    }
    
    // User storage
    func saveUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            userDefaults.set(encoded, forKey: userKey)
        }
    }
    
    func loadUser() -> User? {
        guard let data = userDefaults.data(forKey: userKey),
              let decoded = try? JSONDecoder().decode(User.self, from: data) else {
            return nil
        }
        return decoded
    }
    
    func clearUser() {
        userDefaults.removeObject(forKey: userKey)
    }
    
    // Favorites storage
    func saveFavorites(_ productIds: [String]) {
        userDefaults.set(productIds, forKey: favoritesKey)
    }
    
    func loadFavorites() -> [String] {
        return userDefaults.stringArray(forKey: favoritesKey) ?? []
    }
    
    func addFavorite(_ productId: String) {
        var favorites = loadFavorites()
        if !favorites.contains(productId) {
            favorites.append(productId)
            saveFavorites(favorites)
        }
    }
    
    func removeFavorite(_ productId: String) {
        var favorites = loadFavorites()
        favorites.removeAll { $0 == productId }
        saveFavorites(favorites)
    }
    
    func isFavorite(_ productId: String) -> Bool {
        return loadFavorites().contains(productId)
    }
    
    // Wishlist storage
    func saveWishlist(_ productIds: [String]) {
        userDefaults.set(productIds, forKey: wishlistKey)
    }
    
    func loadWishlist() -> [String] {
        return userDefaults.stringArray(forKey: wishlistKey) ?? []
    }
    
    func addToWishlist(_ productId: String) {
        var wishlist = loadWishlist()
        if !wishlist.contains(productId) {
            wishlist.append(productId)
            saveWishlist(wishlist)
        }
    }
    
    func removeFromWishlist(_ productId: String) {
        var wishlist = loadWishlist()
        wishlist.removeAll { $0 == productId }
        saveWishlist(wishlist)
    }
    
    func isInWishlist(_ productId: String) -> Bool {
        return loadWishlist().contains(productId)
    }
    
    // Orders storage
    func saveOrders(_ orders: [Order]) {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        if let encoded = try? encoder.encode(orders) {
            userDefaults.set(encoded, forKey: ordersKey)
        }
    }
    
    func loadOrders() -> [Order] {
        guard let data = userDefaults.data(forKey: ordersKey) else {
            return []
        }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return (try? decoder.decode([Order].self, from: data)) ?? []
    }
    
    func addOrder(_ order: Order) {
        var orders = loadOrders()
        orders.insert(order, at: 0) // Add newest first
        saveOrders(orders)
    }
}


