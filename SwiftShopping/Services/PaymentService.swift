import Foundation
import PassKit

class PaymentService: NSObject, ObservableObject {
    static let shared = PaymentService()
    
    @Published var canMakePayments: Bool = false
    @Published var paymentRequest: PKPaymentRequest?
    
    private override init() {
        super.init()
        canMakePayments = PKPaymentAuthorizationController.canMakePayments()
    }
    
    func createPaymentRequest(for amount: Double, description: String) -> PKPaymentRequest? {
        guard canMakePayments else { return nil }
        
        let request = PKPaymentRequest()
        request.merchantIdentifier = "merchant.com.swiftshopping" // Replace with your merchant ID
        request.supportedNetworks = [.visa, .masterCard, .amex, .discover]
        request.merchantCapabilities = .capability3DS
        request.countryCode = "US"
        request.currencyCode = "USD"
        
        // Payment summary items
        let item = PKPaymentSummaryItem(label: description, amount: NSDecimalNumber(value: amount))
        request.paymentSummaryItems = [item]
        
        return request
    }
    
    func processPayment(request: PKPaymentRequest, completion: @escaping (Bool, Error?) -> Void) {
        let paymentController = PKPaymentAuthorizationController(paymentRequest: request)
        paymentController.delegate = self
        paymentController.present { presented in
            if !presented {
                completion(false, NSError(domain: "PaymentService", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to present payment sheet"]))
            }
        }
    }
    
    var paymentCompletion: ((Bool, Error?) -> Void)?
}

extension PaymentService: PKPaymentAuthorizationControllerDelegate {
    func paymentAuthorizationController(_ controller: PKPaymentAuthorizationController, didAuthorizePayment payment: PKPayment, handler completion: @escaping (PKPaymentAuthorizationResult) -> Void) {
        // Process payment here - in a real app, you'd send this to your backend
        // For demo purposes, we'll simulate success
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            completion(PKPaymentAuthorizationResult(status: .success, errors: nil))
            self.paymentCompletion?(true, nil)
        }
    }
    
    func paymentAuthorizationControllerDidFinish(_ controller: PKPaymentAuthorizationController) {
        controller.dismiss {
            // Payment finished
        }
    }
}


