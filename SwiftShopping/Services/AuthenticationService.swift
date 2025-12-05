import Foundation
import LocalAuthentication

class AuthenticationService: ObservableObject {
    static let shared = AuthenticationService()
    
    @Published var isAuthenticated = false
    @Published var biometricType: BiometricType = .none
    
    enum BiometricType {
        case none
        case touchID
        case faceID
    }
    
    private init() {
        checkBiometricType()
    }
    
    func checkBiometricType() {
        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            switch context.biometryType {
            case .faceID:
                biometricType = .faceID
            case .touchID:
                biometricType = .touchID
            default:
                biometricType = .none
            }
        } else {
            biometricType = .none
        }
    }
    
    func authenticate(completion: @escaping (Bool, String?) -> Void) {
        let context = LAContext()
        var error: NSError?
        
        guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) else {
            completion(false, "Biometric authentication not available")
            return
        }
        
        let reason: String
        switch biometricType {
        case .faceID:
            reason = "Use Face ID to authenticate"
        case .touchID:
            reason = "Use Touch ID to authenticate"
        case .none:
            completion(false, "Biometric authentication not available")
            return
        }
        
        context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, error in
            DispatchQueue.main.async {
                if success {
                    self.isAuthenticated = true
                    completion(true, nil)
                } else {
                    self.isAuthenticated = false
                    completion(false, error?.localizedDescription ?? "Authentication failed")
                }
            }
        }
    }
    
    func logout() {
        isAuthenticated = false
    }
}


