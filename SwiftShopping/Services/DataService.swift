import Foundation

class DataService: ObservableObject {
    static let shared = DataService()
    
    @Published var products: [Product] = []
    @Published var categories: [Category] = []
    @Published var reviews: [Review] = []
    
    private init() {
        loadData()
    }
    
    func loadData() {
        loadProducts()
        loadCategories()
        loadReviews()
    }
    
    private func loadProducts() {
        guard let url = Bundle.main.url(forResource: "products", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Failed to load products.json")
            return
        }
        
        let decoder = JSONDecoder()
        if let decoded = try? decoder.decode([Product].self, from: data) {
            DispatchQueue.main.async {
                self.products = decoded
            }
        }
    }
    
    private func loadCategories() {
        guard let url = Bundle.main.url(forResource: "categories", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Failed to load categories.json")
            return
        }
        
        let decoder = JSONDecoder()
        if let decoded = try? decoder.decode([Category].self, from: data) {
            DispatchQueue.main.async {
                self.categories = decoded
            }
        }
    }
    
    private func loadReviews() {
        guard let url = Bundle.main.url(forResource: "reviews", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Failed to load reviews.json")
            return
        }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        if let decoded = try? decoder.decode([Review].self, from: data) {
            DispatchQueue.main.async {
                self.reviews = decoded
            }
        }
    }
    
    // Product methods
    func getAllProducts() -> [Product] {
        return products
    }
    
    func getProduct(byId id: String) -> Product? {
        return products.first { $0.id == id }
    }
    
    func getProducts(byCategory categoryId: String) -> [Product] {
        if categoryId == "all" {
            return products
        }
        return products.filter { $0.categoryId == categoryId }
    }
    
    func searchProducts(query: String) -> [Product] {
        guard !query.isEmpty else { return products }
        let lowercasedQuery = query.lowercased()
        return products.filter {
            $0.name.lowercased().contains(lowercasedQuery) ||
            $0.description.lowercased().contains(lowercasedQuery) ||
            ($0.brand?.lowercased().contains(lowercasedQuery) ?? false)
        }
    }
    
    func filterProducts(categoryId: String? = nil, minPrice: Double? = nil, maxPrice: Double? = nil, minRating: Double? = nil) -> [Product] {
        var filtered = products
        
        if let categoryId = categoryId, categoryId != "all" {
            filtered = filtered.filter { $0.categoryId == categoryId }
        }
        
        if let minPrice = minPrice {
            filtered = filtered.filter { $0.price >= minPrice }
        }
        
        if let maxPrice = maxPrice {
            filtered = filtered.filter { $0.price <= maxPrice }
        }
        
        if let minRating = minRating {
            filtered = filtered.filter { $0.rating >= minRating }
        }
        
        return filtered
    }
    
    // Review methods
    func getReviews(for productId: String) -> [Review] {
        return reviews.filter { $0.productId == productId }
    }
    
    func getAverageRating(for productId: String) -> Double {
        let productReviews = getReviews(for: productId)
        guard !productReviews.isEmpty else { return 0 }
        let sum = productReviews.reduce(0) { $0 + Double($1.rating) }
        return sum / Double(productReviews.count)
    }
    
    func getRecommendedProducts(for product: Product, limit: Int = 4) -> [Product] {
        return products
            .filter { $0.categoryId == product.categoryId && $0.id != product.id }
            .sorted { $0.rating > $1.rating }
            .prefix(limit)
            .map { $0 }
    }
}


