import Foundation

struct CartItem: Identifiable, Codable, Hashable {
    let id: String
    let product: Product
    var quantity: Int
    var selectedSize: String?
    var selectedColor: String?
    
    var totalPrice: Double {
        return product.price * Double(quantity)
    }
    
    var formattedTotalPrice: String {
        return String(format: "$%.2f", totalPrice)
    }
    
    init(id: String = UUID().uuidString, product: Product, quantity: Int = 1, selectedSize: String? = nil, selectedColor: String? = nil) {
        self.id = id
        self.product = product
        self.quantity = quantity
        self.selectedSize = selectedSize
        self.selectedColor = selectedColor
    }
}


