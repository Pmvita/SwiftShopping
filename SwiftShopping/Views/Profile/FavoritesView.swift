import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var dataService: DataService
    @Environment(\.dismiss) var dismiss
    
    var favoriteProducts: [Product] {
        guard let user = authViewModel.currentUser else { return [] }
        return user.favoriteProductIds.compactMap { productId in
            dataService.getProduct(byId: productId)
        }
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if favoriteProducts.isEmpty {
                    EmptyStateView(
                        icon: "heart",
                        title: "No Favorites",
                        message: "Products you favorite will appear here"
                    )
                } else {
                    ScrollView {
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 16),
                            GridItem(.flexible(), spacing: 16)
                        ], spacing: 16) {
                            ForEach(favoriteProducts) { product in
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
            .navigationTitle("Favorites")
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


