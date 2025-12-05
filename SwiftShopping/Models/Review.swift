import Foundation

struct Review: Identifiable, Codable, Hashable {
    let id: String
    let productId: String
    let userId: String
    let userName: String
    let rating: Int
    let comment: String
    let date: Date
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
    
    init(id: String = UUID().uuidString, productId: String, userId: String, userName: String, rating: Int, comment: String, date: Date = Date()) {
        self.id = id
        self.productId = productId
        self.userId = userId
        self.userName = userName
        self.rating = rating
        self.comment = comment
        self.date = date
    }
}


