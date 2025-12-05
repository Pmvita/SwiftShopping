import Foundation

struct Product: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let description: String
    let price: Double
    let images: [String]
    let category: String
    let categoryId: String
    let rating: Double
    let reviewCount: Int
    let stock: Int
    let sizes: [String]?
    let colors: [String]?
    let brand: String?
    
    var formattedPrice: String {
        return String(format: "$%.2f", price)
    }
    
    var isInStock: Bool {
        return stock > 0
    }
}


