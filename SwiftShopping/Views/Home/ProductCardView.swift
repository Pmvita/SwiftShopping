import SwiftUI

struct ProductCardView: View {
    let product: Product
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Product Image
            AsyncImage(url: URL(string: product.images.first ?? "")) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
                    .overlay(
                        Image(systemName: "photo")
                            .foregroundColor(.gray)
                    )
            }
            .frame(height: 180)
            .clipped()
            .cornerRadius(AppConstants.CornerRadius.medium)
            
            // Product Info
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.headline)
                    .lineLimit(2)
                
                HStack {
                    Text(product.formattedPrice)
                        .font(.title3)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                    HStack(spacing: 2) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                        Text(String(format: "%.1f", product.rating))
                            .font(.caption)
                    }
                }
                
                if !product.isInStock {
                    Text("Out of Stock")
                        .font(.caption)
                        .foregroundColor(.red)
                }
            }
            .padding(.horizontal, 4)
        }
        .cardStyle()
    }
}


