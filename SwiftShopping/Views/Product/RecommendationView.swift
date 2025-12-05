import SwiftUI

struct RecommendationView: View {
    let products: [Product]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("You May Also Like")
                .font(.title2)
                .fontWeight(.bold)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(products) { product in
                        NavigationLink(destination: ProductDetailView(product: product)) {
                            ProductCardView(product: product)
                                .frame(width: 180)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical)
    }
}


