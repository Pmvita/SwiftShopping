import Foundation

struct User: Identifiable, Codable {
    let id: String
    var name: String
    var email: String
    var addresses: [Address]
    var paymentMethods: [PaymentMethod]
    var favoriteProductIds: [String]
    var wishlistProductIds: [String]
    
    init(id: String = UUID().uuidString, name: String, email: String, addresses: [Address] = [], paymentMethods: [PaymentMethod] = [], favoriteProductIds: [String] = [], wishlistProductIds: [String] = []) {
        self.id = id
        self.name = name
        self.email = email
        self.addresses = addresses
        self.paymentMethods = paymentMethods
        self.favoriteProductIds = favoriteProductIds
        self.wishlistProductIds = wishlistProductIds
    }
}


