import Foundation

struct Order: Identifiable, Codable, Hashable {
    let id: String
    let items: [CartItem]
    let total: Double
    let status: OrderStatus
    let date: Date
    let shippingAddress: Address
    let paymentMethod: PaymentMethod
    
    var formattedTotal: String {
        return String(format: "$%.2f", total)
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    init(id: String = UUID().uuidString, items: [CartItem], total: Double, status: OrderStatus = .pending, date: Date = Date(), shippingAddress: Address, paymentMethod: PaymentMethod) {
        self.id = id
        self.items = items
        self.total = total
        self.status = status
        self.date = date
        self.shippingAddress = shippingAddress
        self.paymentMethod = paymentMethod
    }
}

enum OrderStatus: String, Codable, CaseIterable {
    case pending = "Pending"
    case processing = "Processing"
    case shipped = "Shipped"
    case delivered = "Delivered"
    case cancelled = "Cancelled"
}

struct Address: Codable, Hashable {
    let street: String
    let city: String
    let state: String
    let zipCode: String
    let country: String
    
    var fullAddress: String {
        return "\(street), \(city), \(state) \(zipCode), \(country)"
    }
}

enum PaymentMethod: String, Codable, CaseIterable {
    case applePay = "Apple Pay"
    case creditCard = "Credit Card"
    case paypal = "PayPal"
}


