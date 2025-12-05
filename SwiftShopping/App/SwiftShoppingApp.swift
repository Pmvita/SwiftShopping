import SwiftUI

@main
struct SwiftShoppingApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var cartViewModel = CartViewModel()
    @StateObject private var orderViewModel = OrderViewModel()
    @StateObject private var dataService = DataService.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
                .environmentObject(cartViewModel)
                .environmentObject(orderViewModel)
                .environmentObject(dataService)
                .onAppear {
                    // Request notification permission on app launch
                    NotificationService.shared.requestPermission { _ in }
                }
        }
    }
}

