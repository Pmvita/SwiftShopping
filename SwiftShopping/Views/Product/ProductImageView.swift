import SwiftUI

struct ProductImageView: View {
    let images: [String]
    @Binding var selectedIndex: Int
    @State private var dragOffset: CGFloat = 0
    
    var body: some View {
        TabView(selection: $selectedIndex) {
            ForEach(Array(images.enumerated()), id: \.offset) { index, imageUrl in
                AsyncImage(url: URL(string: imageUrl)) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                } placeholder: {
                    Rectangle()
                        .fill(Color.gray.opacity(0.2))
                        .overlay(
                            ProgressView()
                        )
                }
                .tag(index)
            }
        }
        .tabViewStyle(.page)
        .frame(height: 400)
        .indexViewStyle(.page(backgroundDisplayMode: .always))
    }
}


