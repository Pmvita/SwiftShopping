import Foundation

struct Category: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let icon: String?
    
    static let all = Category(id: "all", name: "All", icon: nil)
}


