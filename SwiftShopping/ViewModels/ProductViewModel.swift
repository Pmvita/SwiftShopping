import Foundation
import Combine

class ProductViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var filteredProducts: [Product] = []
    @Published var selectedCategory: Category = .all
    @Published var searchText = ""
    @Published var isLoading = false
    @Published var minPrice: Double?
    @Published var maxPrice: Double?
    @Published var minRating: Double?
    
    private let dataService = DataService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadProducts()
        setupBindings()
    }
    
    private func setupBindings() {
        // Observe data service products
        dataService.$products
            .sink { [weak self] products in
                self?.products = products
                self?.applyFilters()
            }
            .store(in: &cancellables)
        
        // Observe search text changes
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .sink { [weak self] _ in
                self?.applyFilters()
            }
            .store(in: &cancellables)
        
        // Observe category changes
        $selectedCategory
            .sink { [weak self] _ in
                self?.applyFilters()
            }
            .store(in: &cancellables)
    }
    
    func loadProducts() {
        isLoading = true
        dataService.loadData()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.isLoading = false
        }
    }
    
    func applyFilters() {
        var filtered = products
        
        // Category filter
        if selectedCategory.id != "all" {
            filtered = filtered.filter { $0.categoryId == selectedCategory.id }
        }
        
        // Search filter
        if !searchText.isEmpty {
            filtered = dataService.searchProducts(query: searchText)
            if selectedCategory.id != "all" {
                filtered = filtered.filter { $0.categoryId == selectedCategory.id }
            }
        }
        
        // Price filter
        if let minPrice = minPrice {
            filtered = filtered.filter { $0.price >= minPrice }
        }
        if let maxPrice = maxPrice {
            filtered = filtered.filter { $0.price <= maxPrice }
        }
        
        // Rating filter
        if let minRating = minRating {
            filtered = filtered.filter { $0.rating >= minRating }
        }
        
        filteredProducts = filtered
    }
    
    func clearFilters() {
        selectedCategory = .all
        searchText = ""
        minPrice = nil
        maxPrice = nil
        minRating = nil
        applyFilters()
    }
    
    func getProduct(byId id: String) -> Product? {
        return dataService.getProduct(byId: id)
    }
    
    func getRecommendedProducts(for product: Product) -> [Product] {
        return dataService.getRecommendedProducts(for: product)
    }
}


