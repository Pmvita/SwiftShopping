import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = ProductViewModel()
    @State private var searchText = ""
    @State private var showFilters = false
    @EnvironmentObject var dataService: DataService
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.secondary)
                    
                    TextField("Search products...", text: $searchText)
                        .textFieldStyle(.plain)
                        .onChange(of: searchText) { newValue in
                            viewModel.searchText = newValue
                            viewModel.applyFilters()
                        }
                    
                    if !searchText.isEmpty {
                        Button(action: {
                            searchText = ""
                            viewModel.searchText = ""
                            viewModel.applyFilters()
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Button(action: {
                        showFilters = true
                    }) {
                        Image(systemName: "slider.horizontal.3")
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
                .background(Color(uiColor: .secondarySystemBackground))
                .cornerRadius(10)
                .padding()
                
                // Results
                if viewModel.isLoading {
                    LoadingView()
                } else if viewModel.filteredProducts.isEmpty && !searchText.isEmpty {
                    EmptyStateView(
                        icon: "magnifyingglass",
                        title: "No Results",
                        message: "Try different search terms or adjust your filters"
                    )
                } else if viewModel.filteredProducts.isEmpty {
                    EmptyStateView(
                        icon: "magnifyingglass",
                        title: "Start Searching",
                        message: "Enter a product name, brand, or description to find what you're looking for"
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(viewModel.filteredProducts) { product in
                                NavigationLink(destination: ProductDetailView(product: product)) {
                                    HStack(spacing: 12) {
                                        AsyncImage(url: URL(string: product.images.first ?? "")) { image in
                                            image
                                                .resizable()
                                                .aspectRatio(contentMode: .fill)
                                        } placeholder: {
                                            Rectangle()
                                                .fill(Color.gray.opacity(0.2))
                                        }
                                        .frame(width: 100, height: 100)
                                        .cornerRadius(8)
                                        
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(product.name)
                                                .font(.headline)
                                                .lineLimit(2)
                                                .foregroundColor(.primary)
                                            
                                            Text(product.formattedPrice)
                                                .font(.subheadline)
                                                .foregroundColor(.secondary)
                                            
                                            HStack(spacing: 4) {
                                                Image(systemName: "star.fill")
                                                    .foregroundColor(.yellow)
                                                    .font(.caption)
                                                Text(String(format: "%.1f", product.rating))
                                                    .font(.caption)
                                            }
                                        }
                                        
                                        Spacer()
                                    }
                                    .padding()
                                    .cardStyle()
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Search")
            .sheet(isPresented: $showFilters) {
                FilterView(viewModel: viewModel)
            }
        }
    }
}


