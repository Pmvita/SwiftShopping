import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = ProfileViewModel()
    @State private var showSettings = false
    @State private var showOrderHistory = false
    @State private var showFavorites = false
    @State private var showWishlist = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 12) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 80))
                            .foregroundColor(AppConstants.Colors.primary)
                        
                        if let user = authViewModel.currentUser {
                            Text(user.name)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text(user.email)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    
                    // Quick Actions
                    VStack(spacing: 12) {
                        ProfileActionRow(
                            icon: "heart.fill",
                            title: "Favorites",
                            subtitle: "\(viewModel.favoriteProducts.count) items"
                        ) {
                            showFavorites = true
                        }
                        
                        Divider()
                        
                        ProfileActionRow(
                            icon: "star.fill",
                            title: "Wishlist",
                            subtitle: "\(viewModel.wishlistProducts.count) items"
                        ) {
                            showWishlist = true
                        }
                        
                        Divider()
                        
                        ProfileActionRow(
                            icon: "clock.fill",
                            title: "Order History",
                            subtitle: "View past orders"
                        ) {
                            showOrderHistory = true
                        }
                        
                        Divider()
                        
                        ProfileActionRow(
                            icon: "gear",
                            title: "Settings",
                            subtitle: "App preferences"
                        ) {
                            showSettings = true
                        }
                    }
                    .padding()
                    .cardStyle()
                    
                    // Logout Button
                    Button(action: {
                        authViewModel.logout()
                    }) {
                        Text("Sign Out")
                            .font(.headline)
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(8)
                    }
                    .padding(.horizontal)
                }
                .padding()
            }
            .navigationTitle("Profile")
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
            .sheet(isPresented: $showOrderHistory) {
                OrderHistoryView()
            }
            .sheet(isPresented: $showFavorites) {
                FavoritesView()
            }
            .sheet(isPresented: $showWishlist) {
                WishlistView()
            }
        }
        .onAppear {
            viewModel.setAuthViewModel(authViewModel)
        }
    }
}

struct ProfileActionRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(AppConstants.Colors.primary)
                    .frame(width: 40)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

