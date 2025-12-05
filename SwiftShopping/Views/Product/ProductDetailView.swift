import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @EnvironmentObject var cartViewModel: CartViewModel
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var dataService: DataService
    @State private var selectedImageIndex = 0
    @State private var selectedSize: String?
    @State private var selectedColor: String?
    @State private var quantity = 1
    @State private var showAddedToCart = false
    
    var reviews: [Review] {
        dataService.getReviews(for: product.id)
    }
    
    var recommendedProducts: [Product] {
        dataService.getRecommendedProducts(for: product)
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Image Gallery
                ProductImageView(images: product.images, selectedIndex: $selectedImageIndex)
                
                VStack(alignment: .leading, spacing: 16) {
                    // Product Info
                    Text(product.name)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    HStack {
                        Text(product.formattedPrice)
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                            Text(String(format: "%.1f", product.rating))
                            Text("(\(product.reviewCount))")
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Text(product.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    // Size Selection
                    if let sizes = product.sizes, !sizes.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Size")
                                .font(.headline)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(sizes, id: \.self) { size in
                                        Button(action: {
                                            selectedSize = size
                                        }) {
                                            Text(size)
                                                .padding(.horizontal, 16)
                                                .padding(.vertical, 8)
                                                .background(selectedSize == size ? AppConstants.Colors.primary : Color(uiColor: .secondarySystemBackground))
                                                .foregroundColor(selectedSize == size ? .white : .primary)
                                                .cornerRadius(8)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    // Color Selection
                    if let colors = product.colors, !colors.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Color")
                                .font(.headline)
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(colors, id: \.self) { color in
                                        Button(action: {
                                            selectedColor = color
                                        }) {
                                            Text(color)
                                                .padding(.horizontal, 16)
                                                .padding(.vertical, 8)
                                                .background(selectedColor == color ? AppConstants.Colors.primary : Color(uiColor: .secondarySystemBackground))
                                                .foregroundColor(selectedColor == color ? .white : .primary)
                                                .cornerRadius(8)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    // Quantity Selector
                    HStack {
                        Text("Quantity")
                            .font(.headline)
                        Spacer()
                        HStack(spacing: 16) {
                            Button(action: {
                                if quantity > 1 {
                                    quantity -= 1
                                }
                            }) {
                                Image(systemName: "minus.circle.fill")
                                    .font(.title2)
                            }
                            Text("\(quantity)")
                                .font(.title3)
                                .frame(minWidth: 30)
                            Button(action: {
                                quantity += 1
                            }) {
                                Image(systemName: "plus.circle.fill")
                                    .font(.title2)
                            }
                        }
                    }
                    
                    Divider()
                    
                    // Action Buttons
                    HStack(spacing: 12) {
                        Button(action: {
                            authViewModel.toggleFavorite(productId: product.id)
                        }) {
                            Image(systemName: authViewModel.isFavorite(productId: product.id) ? "heart.fill" : "heart")
                                .font(.title2)
                                .foregroundColor(authViewModel.isFavorite(productId: product.id) ? .red : .primary)
                                .frame(width: 50, height: 50)
                                .background(Color(uiColor: .secondarySystemBackground))
                                .cornerRadius(8)
                        }
                        
                        PrimaryButton(title: product.isInStock ? "Add to Cart" : "Out of Stock", action: {
                            if product.isInStock {
                                cartViewModel.addToCart(product: product, quantity: quantity, size: selectedSize, color: selectedColor)
                                showAddedToCart = true
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                    showAddedToCart = false
                                }
                            }
                        })
                        .disabled(!product.isInStock)
                    }
                    
                    if showAddedToCart {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                            Text("Added to cart!")
                                .foregroundColor(.green)
                        }
                        .transition(.opacity)
                    }
                    
                    Divider()
                    
                    // Reviews Section
                    if !reviews.isEmpty {
                        ReviewListView(productId: product.id)
                    }
                    
                    // Recommendations
                    if !recommendedProducts.isEmpty {
                        RecommendationView(products: recommendedProducts)
                    }
                }
                .padding()
            }
        }
        .navigationTitle(product.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}


