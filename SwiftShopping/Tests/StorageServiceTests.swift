import XCTest
// Note: Replace 'SwiftShopping' with your actual module name when adding to Xcode project
// @testable import SwiftShopping

final class StorageServiceTests: XCTestCase {
    var storageService: StorageService!
    var testProduct: Product!
    var testUser: User!
    
    override func setUp() {
        super.setUp()
        storageService = StorageService.shared
        testProduct = Product(
            id: "test-1",
            name: "Test Product",
            description: "Test",
            price: 99.99,
            images: ["test.jpg"],
            category: "Test",
            categoryId: "test",
            rating: 4.5,
            reviewCount: 10,
            stock: 5,
            sizes: nil,
            colors: nil,
            brand: nil
        )
        testUser = User(name: "Test User", email: "test@example.com")
    }
    
    override func tearDown() {
        storageService.clearCart()
        storageService.clearUser()
        super.tearDown()
    }
    
    func testSaveAndLoadCart() {
        // Given
        let cartItem = CartItem(product: testProduct, quantity: 2)
        let cartItems = [cartItem]
        
        // When
        storageService.saveCart(cartItems)
        let loadedItems = storageService.loadCart()
        
        // Then
        XCTAssertEqual(loadedItems.count, 1, "Cart should have 1 item")
        XCTAssertEqual(loadedItems.first?.product.id, testProduct.id, "Product ID should match")
    }
    
    func testSaveAndLoadUser() {
        // When
        storageService.saveUser(testUser)
        let loadedUser = storageService.loadUser()
        
        // Then
        XCTAssertNotNil(loadedUser, "User should be loaded")
        XCTAssertEqual(loadedUser?.email, testUser.email, "Email should match")
    }
    
    func testFavorites() {
        // When
        storageService.addFavorite("product-1")
        storageService.addFavorite("product-2")
        
        // Then
        XCTAssertTrue(storageService.isFavorite("product-1"), "Product 1 should be favorite")
        XCTAssertTrue(storageService.isFavorite("product-2"), "Product 2 should be favorite")
        
        // When
        storageService.removeFavorite("product-1")
        
        // Then
        XCTAssertFalse(storageService.isFavorite("product-1"), "Product 1 should not be favorite")
        XCTAssertTrue(storageService.isFavorite("product-2"), "Product 2 should still be favorite")
    }
    
    func testWishlist() {
        // When
        storageService.addToWishlist("product-1")
        storageService.addToWishlist("product-2")
        
        // Then
        XCTAssertTrue(storageService.isInWishlist("product-1"), "Product 1 should be in wishlist")
        
        // When
        storageService.removeFromWishlist("product-1")
        
        // Then
        XCTAssertFalse(storageService.isInWishlist("product-1"), "Product 1 should not be in wishlist")
    }
    
    func testOrders() {
        // Given
        let address = Address(street: "123 Test St", city: "Test City", state: "TS", zipCode: "12345", country: "USA")
        let cartItem = CartItem(product: testProduct, quantity: 1)
        let order = Order(
            items: [cartItem],
            total: 99.99,
            status: .pending,
            date: Date(),
            shippingAddress: address,
            paymentMethod: .creditCard
        )
        
        // When
        storageService.addOrder(order)
        let orders = storageService.loadOrders()
        
        // Then
        XCTAssertEqual(orders.count, 1, "Should have 1 order")
        XCTAssertEqual(orders.first?.id, order.id, "Order ID should match")
    }
}

