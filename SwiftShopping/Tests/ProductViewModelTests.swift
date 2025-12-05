import XCTest
// Note: Replace 'SwiftShopping' with your actual module name when adding to Xcode project
// @testable import SwiftShopping

final class ProductViewModelTests: XCTestCase {
    var viewModel: ProductViewModel!
    var dataService: DataService!
    
    override func setUp() {
        super.setUp()
        dataService = DataService.shared
        viewModel = ProductViewModel()
    }
    
    override func tearDown() {
        viewModel = nil
        super.tearDown()
    }
    
    func testLoadProducts() {
        // Given
        let expectation = XCTestExpectation(description: "Products loaded")
        
        // When
        viewModel.loadProducts()
        
        // Then
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            XCTAssertFalse(self.viewModel.products.isEmpty, "Products should be loaded")
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 2.0)
    }
    
    func testFilterByCategory() {
        // Given
        viewModel.loadProducts()
        let testCategory = Category(id: "electronics", name: "Electronics", icon: nil)
        
        // When
        viewModel.selectedCategory = testCategory
        viewModel.applyFilters()
        
        // Then
        XCTAssertTrue(viewModel.filteredProducts.allSatisfy { $0.categoryId == "electronics" },
                     "All filtered products should be in electronics category")
    }
    
    func testSearchProducts() {
        // Given
        viewModel.loadProducts()
        
        // When
        viewModel.searchText = "iPhone"
        viewModel.applyFilters()
        
        // Then
        XCTAssertTrue(viewModel.filteredProducts.allSatisfy { 
            $0.name.lowercased().contains("iphone") || 
            $0.description.lowercased().contains("iphone")
        }, "All filtered products should contain 'iPhone'")
    }
    
    func testClearFilters() {
        // Given
        viewModel.searchText = "test"
        viewModel.selectedCategory = Category(id: "test", name: "Test", icon: nil)
        
        // When
        viewModel.clearFilters()
        
        // Then
        XCTAssertEqual(viewModel.searchText, "", "Search text should be cleared")
        XCTAssertEqual(viewModel.selectedCategory.id, "all", "Category should be reset to 'all'")
    }
}

