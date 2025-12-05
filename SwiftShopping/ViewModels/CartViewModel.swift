import Foundation
import Combine

class CartViewModel: ObservableObject {
    @Published var cartItems: [CartItem] = []
    @Published var isLoading = false
    
    private let storageService = StorageService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadCart()
    }
    
    func loadCart() {
        cartItems = storageService.loadCart()
    }
    
    func addToCart(product: Product, quantity: Int = 1, size: String? = nil, color: String? = nil) {
        if let existingItemIndex = cartItems.firstIndex(where: { $0.product.id == product.id && $0.selectedSize == size && $0.selectedColor == color }) {
            cartItems[existingItemIndex].quantity += quantity
        } else {
            let newItem = CartItem(product: product, quantity: quantity, selectedSize: size, selectedColor: color)
            cartItems.append(newItem)
        }
        saveCart()
    }
    
    func removeFromCart(_ item: CartItem) {
        cartItems.removeAll { $0.id == item.id }
        saveCart()
    }
    
    func updateQuantity(for item: CartItem, quantity: Int) {
        guard let index = cartItems.firstIndex(where: { $0.id == item.id }) else { return }
        if quantity <= 0 {
            removeFromCart(item)
        } else {
            cartItems[index].quantity = quantity
            saveCart()
        }
    }
    
    func clearCart() {
        cartItems.removeAll()
        storageService.clearCart()
    }
    
    var totalItems: Int {
        return cartItems.reduce(0) { $0 + $1.quantity }
    }
    
    var subtotal: Double {
        return cartItems.reduce(0) { $0 + $1.totalPrice }
    }
    
    var shipping: Double {
        return subtotal > 50 ? 0 : 9.99
    }
    
    var total: Double {
        return subtotal + shipping
    }
    
    var formattedSubtotal: String {
        return String(format: "$%.2f", subtotal)
    }
    
    var formattedShipping: String {
        return shipping == 0 ? "Free" : String(format: "$%.2f", shipping)
    }
    
    var formattedTotal: String {
        return String(format: "$%.2f", total)
    }
    
    func saveCart() {
        storageService.saveCart(cartItems)
    }
    
    var isEmpty: Bool {
        return cartItems.isEmpty
    }
}


