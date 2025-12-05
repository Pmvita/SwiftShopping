import XCTest
// Note: Replace 'SwiftShopping' with your actual module name when adding to Xcode project
// @testable import SwiftShopping

final class CartViewModelTests: XCTestCase {
    var viewModel: CartViewModel!
    var testProduct: Product!
    
    override func setUp() {
        super.setUp()
        viewModel = CartViewModel()
        testProduct = Product(
            id: "test-1",
            name: "Test Product",
            description: "Test Description",
            price: 99.99,
            images: ["test.jpg"],
            category: "Test",
            categoryId: "test",
            rating: 4.5,
            reviewCount: 10,
            stock: 5,
            sizes: nil,
            colors: nil,
            brand: "Test Brand"
        )
    }
    
    override func tearDown() {
        viewModel.clearCart()
        viewModel = nil
        testProduct = nil
        super.tearDown()
    }
    
    func testAddToCart() {
        // When
        viewModel.addToCart(product: testProduct, quantity: 2)
        
        // Then
        XCTAssertEqual(viewModel.cartItems.count, 1, "Cart should have 1 item")
        XCTAssertEqual(viewModel.cartItems.first?.quantity, 2, "Item quantity should be 2")
        XCTAssertEqual(viewModel.totalItems, 2, "Total items should be 2")
    }
    
    func testRemoveFromCart() {
        // Given
        viewModel.addToCart(product: testProduct)
        let item = viewModel.cartItems.first!
        
        // When
        viewModel.removeFromCart(item)
        
        // Then
        XCTAssertTrue(viewModel.cartItems.isEmpty, "Cart should be empty")
    }
    
    func testUpdateQuantity() {
        // Given
        viewModel.addToCart(product: testProduct, quantity: 1)
        let item = viewModel.cartItems.first!
        
        // When
        viewModel.updateQuantity(for: item, quantity: 5)
        
        // Then
        XCTAssertEqual(viewModel.cartItems.first?.quantity, 5, "Quantity should be updated to 5")
    }
    
    func testCalculateTotal() {
        // Given
        viewModel.addToCart(product: testProduct, quantity: 2)
        
        // When
        let subtotal = viewModel.subtotal
        let total = viewModel.total
        
        // Then
        XCTAssertEqual(subtotal, 199.98, accuracy: 0.01, "Subtotal should be 199.98")
        XCTAssertGreaterThan(total, subtotal, "Total should include shipping")
    }
    
    func testFreeShipping() {
        // Given - Add items worth more than $50
        let expensiveProduct = Product(
            id: "test-2",
            name: "Expensive Product",
            description: "Test",
            price: 60.0,
            images: ["test.jpg"],
            category: "Test",
            categoryId: "test",
            rating: 4.0,
            reviewCount: 5,
            stock: 1,
            sizes: nil,
            colors: nil,
            brand: nil
        )
        
        // When
        viewModel.addToCart(product: expensiveProduct)
        
        // Then
        XCTAssertEqual(viewModel.shipping, 0, "Shipping should be free for orders over $50")
    }
}

