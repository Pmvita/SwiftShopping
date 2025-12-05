import SwiftUI

struct WishlistView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var dataService: DataService
    @Environment(\.dismiss) var dismiss
    
    var wishlistProducts: [Product] {
        guard let user = authViewModel.currentUser else { return [] }
        return user.wishlistProductIds.compactMap { productId in
            dataService.getProduct(byId: productId)
        }
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if wishlistProducts.isEmpty {
                    EmptyStateView(
                        icon: "star",
                        title: "Wishlist is Empty",
                        message: "Add products to your wishlist to save them for later"
                    )
                } else {
                    ScrollView {
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 16),
                            GridItem(.flexible(), spacing: 16)
                        ], spacing: 16) {
                            ForEach(wishlistProducts) { product in
                                NavigationLink(destination: ProductDetailView(product: product)) {
                                    ProductCardView(product: product)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Wishlist")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}


