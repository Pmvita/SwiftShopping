import Foundation
import Combine

class OrderViewModel: ObservableObject {
    @Published var orders: [Order] = []
    @Published var isLoading = false
    
    private let storageService = StorageService.shared
    private let notificationService = NotificationService.shared
    
    init() {
        loadOrders()
    }
    
    func loadOrders() {
        orders = storageService.loadOrders()
    }
    
    func createOrder(items: [CartItem], shippingAddress: Address, paymentMethod: PaymentMethod) {
        let subtotal = items.reduce(0) { $0 + $1.totalPrice }
        let shipping = subtotal > 50 ? 0 : 9.99
        let total = subtotal + shipping
        
        let order = Order(
            items: items,
            total: total,
            status: .pending,
            date: Date(),
            shippingAddress: shippingAddress,
            paymentMethod: paymentMethod
        )
        
        orders.insert(order, at: 0)
        storageService.addOrder(order)
        
        // Schedule notifications
        notificationService.scheduleOrderConfirmation(orderId: order.id, total: total)
        
        // Simulate order progression
        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
            self.updateOrderStatus(orderId: order.id, status: .processing)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
            self.updateOrderStatus(orderId: order.id, status: .shipped)
            self.notificationService.scheduleOrderShipped(orderId: order.id)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 15) {
            self.updateOrderStatus(orderId: order.id, status: .delivered)
            self.notificationService.scheduleOrderDelivered(orderId: order.id)
        }
    }
    
    func updateOrderStatus(orderId: String, status: OrderStatus) {
        guard let index = orders.firstIndex(where: { $0.id == orderId }) else { return }
        
        // Create updated order
        let currentOrder = orders[index]
        let updatedOrder = Order(
            id: currentOrder.id,
            items: currentOrder.items,
            total: currentOrder.total,
            status: status,
            date: currentOrder.date,
            shippingAddress: currentOrder.shippingAddress,
            paymentMethod: currentOrder.paymentMethod
        )
        
        orders[index] = updatedOrder
        storageService.saveOrders(orders)
    }
    
    func getOrder(byId id: String) -> Order? {
        return orders.first { $0.id == id }
    }
}


