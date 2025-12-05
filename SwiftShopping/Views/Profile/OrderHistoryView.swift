import SwiftUI

struct OrderHistoryView: View {
    @EnvironmentObject var orderViewModel: OrderViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Group {
                if orderViewModel.orders.isEmpty {
                    EmptyStateView(
                        icon: "bag",
                        title: "No Orders Yet",
                        message: "Your order history will appear here"
                    )
                } else {
                    List {
                        ForEach(orderViewModel.orders) { order in
                            NavigationLink(destination: OrderDetailView(order: order)) {
                                OrderRowView(order: order)
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Order History")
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

struct OrderRowView: View {
    let order: Order
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Order #\(order.id.prefix(8))")
                    .font(.headline)
                
                Spacer()
                
                Text(order.formattedTotal)
                    .font(.headline)
            }
            
            Text(order.formattedDate)
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            HStack {
                Text(order.status.rawValue)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(statusColor(for: order.status).opacity(0.2))
                    .foregroundColor(statusColor(for: order.status))
                    .cornerRadius(4)
                
                Spacer()
                
                Text("\(order.items.count) item\(order.items.count == 1 ? "" : "s")")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
    
    func statusColor(for status: OrderStatus) -> Color {
        switch status {
        case .pending:
            return .orange
        case .processing:
            return .blue
        case .shipped:
            return .purple
        case .delivered:
            return .green
        case .cancelled:
            return .red
        }
    }
}

struct OrderDetailView: View {
    let order: Order
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Order Info
                VStack(alignment: .leading, spacing: 8) {
                    Text("Order #\(order.id.prefix(8))")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text(order.formattedDate)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text(order.status.rawValue)
                        .font(.headline)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.blue.opacity(0.2))
                        .foregroundColor(.blue)
                        .cornerRadius(6)
                }
                
                Divider()
                
                // Items
                VStack(alignment: .leading, spacing: 12) {
                    Text("Items")
                        .font(.headline)
                    
                    ForEach(order.items) { item in
                        HStack {
                            AsyncImage(url: URL(string: item.product.images.first ?? "")) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.2))
                            }
                            .frame(width: 60, height: 60)
                            .cornerRadius(8)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.product.name)
                                    .font(.subheadline)
                                Text("Qty: \(item.quantity)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            Text(item.formattedTotalPrice)
                                .font(.subheadline)
                        }
                    }
                }
                
                Divider()
                
                // Shipping Address
                VStack(alignment: .leading, spacing: 8) {
                    Text("Shipping Address")
                        .font(.headline)
                    
                    Text(order.shippingAddress.fullAddress)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Divider()
                
                // Total
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Total")
                            .font(.headline)
                        Spacer()
                        Text(order.formattedTotal)
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Text("Payment: \(order.paymentMethod.rawValue)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .padding()
        }
        .navigationTitle("Order Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}


