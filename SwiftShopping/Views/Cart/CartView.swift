import SwiftUI

struct CartView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var showCheckout = false
    
    var body: some View {
        NavigationStack {
            VStack {
                if cartViewModel.isEmpty {
                    EmptyStateView(
                        icon: "cart.fill",
                        title: "Your Cart is Empty",
                        message: "Start adding items to your cart to see them here",
                        actionTitle: "Start Shopping",
                        action: {}
                    )
                } else {
                    List {
                        ForEach(cartViewModel.cartItems) { item in
                            CartItemView(item: item)
                        }
                        .onDelete(perform: deleteItems)
                    }
                    .listStyle(.plain)
                    
                    // Cart Summary
                    VStack(spacing: 12) {
                        Divider()
                        
                        HStack {
                            Text("Subtotal")
                            Spacer()
                            Text(cartViewModel.formattedSubtotal)
                        }
                        
                        HStack {
                            Text("Shipping")
                            Spacer()
                            Text(cartViewModel.formattedShipping)
                                .foregroundColor(cartViewModel.shipping == 0 ? .green : .primary)
                        }
                        
                        Divider()
                        
                        HStack {
                            Text("Total")
                                .font(.headline)
                            Spacer()
                            Text(cartViewModel.formattedTotal)
                                .font(.headline)
                                .fontWeight(.bold)
                        }
                        
                        PrimaryButton(title: "Proceed to Checkout", action: {
                            showCheckout = true
                        })
                        .padding(.top, 8)
                    }
                    .padding()
                    .background(Color(uiColor: .secondarySystemBackground))
                }
            }
            .navigationTitle("Cart")
            .toolbar {
                if !cartViewModel.isEmpty {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Clear") {
                            cartViewModel.clearCart()
                        }
                        .foregroundColor(.red)
                    }
                }
            }
            .sheet(isPresented: $showCheckout) {
                CheckoutView()
            }
        }
    }
    
    func deleteItems(at offsets: IndexSet) {
        for index in offsets {
            cartViewModel.removeFromCart(cartViewModel.cartItems[index])
        }
    }
}


