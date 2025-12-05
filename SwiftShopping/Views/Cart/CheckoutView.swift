import SwiftUI
import PassKit

struct CheckoutView: View {
    @EnvironmentObject var cartViewModel: CartViewModel
    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var orderViewModel: OrderViewModel
    @Environment(\.dismiss) var dismiss
    
    @State private var selectedAddress: Address?
    @State private var selectedPaymentMethod: PaymentMethod = .applePay
    @State private var showAddAddress = false
    @State private var isProcessing = false
    @State private var showSuccess = false
    
    private let paymentService = PaymentService.shared
    
    var addresses: [Address] {
        authViewModel.currentUser?.addresses ?? []
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Shipping Address
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Shipping Address")
                            .font(.headline)
                        
                        if addresses.isEmpty {
                            Button(action: {
                                showAddAddress = true
                            }) {
                                HStack {
                                    Image(systemName: "plus.circle")
                                    Text("Add Address")
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(uiColor: .secondarySystemBackground))
                                .cornerRadius(8)
                            }
                        } else {
                            ForEach(addresses.indices, id: \.self) { index in
                                AddressSelectionCard(
                                    address: addresses[index],
                                    isSelected: selectedAddress == addresses[index]
                                ) {
                                    selectedAddress = addresses[index]
                                }
                            }
                            
                            Button("Add New Address") {
                                showAddAddress = true
                            }
                            .font(.subheadline)
                            .foregroundColor(AppConstants.Colors.primary)
                        }
                    }
                    .padding()
                    .cardStyle()
                    
                    // Payment Method
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Payment Method")
                            .font(.headline)
                        
                        ForEach(PaymentMethod.allCases, id: \.self) { method in
                            PaymentMethodCard(
                                method: method,
                                isSelected: selectedPaymentMethod == method
                            ) {
                                selectedPaymentMethod = method
                            }
                        }
                    }
                    .padding()
                    .cardStyle()
                    
                    // Order Summary
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Order Summary")
                            .font(.headline)
                        
                        ForEach(cartViewModel.cartItems) { item in
                            HStack {
                                Text("\(item.quantity)x \(item.product.name)")
                                    .font(.subheadline)
                                Spacer()
                                Text(item.formattedTotalPrice)
                                    .font(.subheadline)
                            }
                        }
                        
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
                    }
                    .padding()
                    .cardStyle()
                    
                    // Payment Button
                    if selectedAddress != nil {
                        if selectedPaymentMethod == .applePay && paymentService.canMakePayments {
                            ApplePayButton(amount: cartViewModel.total) {
                                processApplePay()
                            }
                            .frame(height: 50)
                            .padding(.horizontal)
                        } else {
                            PrimaryButton(title: "Place Order", action: {
                                processOrder()
                            }, isLoading: isProcessing)
                            .padding(.horizontal)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showAddAddress) {
                AddAddressView { address in
                    authViewModel.addAddress(address)
                    selectedAddress = address
                }
            }
            .alert("Order Placed!", isPresented: $showSuccess) {
                Button("OK") {
                    cartViewModel.clearCart()
                    dismiss()
                }
            } message: {
                Text("Your order has been placed successfully. You'll receive a confirmation shortly.")
            }
        }
        .environmentObject(orderViewModel)
    }
    
    func processOrder() {
        guard let address = selectedAddress else { return }
        
        isProcessing = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            orderViewModel.createOrder(
                items: cartViewModel.cartItems,
                shippingAddress: address,
                paymentMethod: selectedPaymentMethod
            )
            isProcessing = false
            showSuccess = true
        }
    }
    
    func processApplePay() {
        guard let address = selectedAddress else { return }
        
        guard let request = paymentService.createPaymentRequest(
            for: cartViewModel.total,
            description: "SwiftShopping Order"
        ) else {
            return
        }
        
        paymentService.processPayment(request: request) { success, error in
            if success {
                orderViewModel.createOrder(
                    items: cartViewModel.cartItems,
                    shippingAddress: address,
                    paymentMethod: .applePay
                )
                showSuccess = true
            }
        }
    }
}

struct AddressSelectionCard: View {
    let address: Address
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(address.fullAddress)
                        .font(.subheadline)
                        .foregroundColor(.primary)
                }
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(AppConstants.Colors.primary)
                }
            }
            .padding()
            .background(isSelected ? Color.blue.opacity(0.1) : Color(uiColor: .secondarySystemBackground))
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSelected ? AppConstants.Colors.primary : Color.clear, lineWidth: 2)
            )
        }
    }
}

struct PaymentMethodCard: View {
    let method: PaymentMethod
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(method.rawValue)
                    .font(.subheadline)
                    .foregroundColor(.primary)
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(AppConstants.Colors.primary)
                }
            }
            .padding()
            .background(isSelected ? Color.blue.opacity(0.1) : Color(uiColor: .secondarySystemBackground))
            .cornerRadius(8)
        }
    }
}

struct ApplePayButton: UIViewRepresentable {
    let amount: Double
    let action: () -> Void
    
    func makeUIView(context: Context) -> PKPaymentButton {
        let button = PKPaymentButton(paymentButtonType: .buy, paymentButtonStyle: .black)
        button.addTarget(context.coordinator, action: #selector(Coordinator.buttonTapped), for: .touchUpInside)
        return button
    }
    
    func updateUIView(_ uiView: PKPaymentButton, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(action: action)
    }
    
    class Coordinator: NSObject {
        let action: () -> Void
        
        init(action: @escaping () -> Void) {
            self.action = action
        }
        
        @objc func buttonTapped() {
            action()
        }
    }
}

struct AddAddressView: View {
    @Environment(\.dismiss) var dismiss
    @State private var street = ""
    @State private var city = ""
    @State private var state = ""
    @State private var zipCode = ""
    @State private var country = "United States"
    
    let onAdd: (Address) -> Void
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Address") {
                    TextField("Street", text: $street)
                    TextField("City", text: $city)
                    TextField("State", text: $state)
                    TextField("Zip Code", text: $zipCode)
                    TextField("Country", text: $country)
                }
            }
            .navigationTitle("Add Address")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let address = Address(
                            street: street,
                            city: city,
                            state: state,
                            zipCode: zipCode,
                            country: country
                        )
                        onAdd(address)
                        dismiss()
                    }
                    .disabled(street.isEmpty || city.isEmpty || state.isEmpty || zipCode.isEmpty)
                }
            }
        }
    }
}


