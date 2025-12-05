import SwiftUI

struct CartItemView: View {
    let item: CartItem
    @EnvironmentObject var cartViewModel: CartViewModel
    
    var body: some View {
        HStack(spacing: 12) {
            // Product Image
            AsyncImage(url: URL(string: item.product.images.first ?? "")) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
            }
            .frame(width: 80, height: 80)
            .cornerRadius(8)
            
            // Product Info
            VStack(alignment: .leading, spacing: 4) {
                Text(item.product.name)
                    .font(.headline)
                    .lineLimit(2)
                
                if let size = item.selectedSize {
                    Text("Size: \(size)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                if let color = item.selectedColor {
                    Text("Color: \(color)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Text(item.product.formattedPrice)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Quantity Controls
            VStack(spacing: 8) {
                Button(action: {
                    cartViewModel.updateQuantity(for: item, quantity: item.quantity + 1)
                }) {
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(AppConstants.Colors.primary)
                }
                
                Text("\(item.quantity)")
                    .font(.headline)
                    .frame(minWidth: 30)
                
                Button(action: {
                    cartViewModel.updateQuantity(for: item, quantity: item.quantity - 1)
                }) {
                    Image(systemName: "minus.circle.fill")
                        .foregroundColor(AppConstants.Colors.primary)
                }
                
                Text(item.formattedTotalPrice)
                    .font(.headline)
                    .padding(.top, 4)
            }
        }
        .padding(.vertical, 8)
    }
}


