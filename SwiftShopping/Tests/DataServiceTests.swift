import XCTest
// Note: Replace 'SwiftShopping' with your actual module name when adding to Xcode project
// @testable import SwiftShopping

final class DataServiceTests: XCTestCase {
    var dataService: DataService!
    
    override func setUp() {
        super.setUp()
        dataService = DataService.shared
        dataService.loadData()
    }
    
    func testLoadProducts() {
        // When
        let products = dataService.getAllProducts()
        
        // Then
        XCTAssertFalse(products.isEmpty, "Products should be loaded")
    }
    
    func testGetProductById() {
        // Given
        let products = dataService.getAllProducts()
        guard let firstProduct = products.first else {
            XCTFail("No products available")
            return
        }
        
        // When
        let foundProduct = dataService.getProduct(byId: firstProduct.id)
        
        // Then
        XCTAssertNotNil(foundProduct, "Product should be found by ID")
        XCTAssertEqual(foundProduct?.id, firstProduct.id, "Product IDs should match")
    }
    
    func testSearchProducts() {
        // When
        let results = dataService.searchProducts(query: "iPhone")
        
        // Then
        XCTAssertFalse(results.isEmpty, "Search should return results for 'iPhone'")
        XCTAssertTrue(results.allSatisfy { 
            $0.name.lowercased().contains("iphone") || 
            $0.description.lowercased().contains("iphone")
        }, "All results should contain 'iPhone'")
    }
    
    func testFilterProducts() {
        // When
        let filtered = dataService.filterProducts(
            categoryId: "electronics",
            minPrice: 100.0,
            maxPrice: 1000.0,
            minRating: 4.0
        )
        
        // Then
        XCTAssertTrue(filtered.allSatisfy { $0.categoryId == "electronics" },
                     "All products should be in electronics category")
        XCTAssertTrue(filtered.allSatisfy { $0.price >= 100.0 && $0.price <= 1000.0 },
                     "All products should be in price range")
        XCTAssertTrue(filtered.allSatisfy { $0.rating >= 4.0 },
                     "All products should have rating >= 4.0")
    }
    
    func testGetReviews() {
        // Given
        let products = dataService.getAllProducts()
        guard let firstProduct = products.first else {
            XCTFail("No products available")
            return
        }
        
        // When
        let reviews = dataService.getReviews(for: firstProduct.id)
        
        // Then
        XCTAssertTrue(reviews.allSatisfy { $0.productId == firstProduct.id },
                     "All reviews should be for the specified product")
    }
    
    func testGetRecommendedProducts() {
        // Given
        let products = dataService.getAllProducts()
        guard let firstProduct = products.first else {
            XCTFail("No products available")
            return
        }
        
        // When
        let recommendations = dataService.getRecommendedProducts(for: firstProduct)
        
        // Then
        XCTAssertTrue(recommendations.count <= 4, "Should return at most 4 recommendations")
        XCTAssertTrue(recommendations.allSatisfy { 
            $0.categoryId == firstProduct.categoryId && $0.id != firstProduct.id 
        }, "Recommendations should be in same category but different product")
    }
}

