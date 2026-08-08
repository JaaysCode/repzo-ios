//
//  WelcomeViewModel.swift
//  repzo-ios
//
//  Handles the entry screen's auth actions. Each method is a stub —
//  wire to Core/Services/AuthService once the backend contract exists.
//

import AuthenticationServices
import Foundation

@Observable
final class WelcomeViewModel {
    var isLoading = false
    var errorMessage: String?

    // MARK: - Sign in with Apple

    func configureAppleRequest(_ request: ASAuthorizationAppleIDRequest) {
        request.requestedScopes = [.fullName, .email]
    }

    func handleAppleCompletion(_ result: Result<ASAuthorization, Error>) {
        switch result {
        case .success(let authorization):
            guard let credential = authorization.credential as? ASAuthorizationAppleIDCredential else {
                return
            }
            // TODO: send credential.identityToken to AuthService → backend
            _ = credential
        case .failure(let error):
            // user cancelled is also routed here — filter that out before surfacing
            let nsError = error as NSError
            if nsError.code != ASAuthorizationError.canceled.rawValue {
                errorMessage = error.localizedDescription
            }
        }
    }

    // MARK: - Sign in with Google

    func signInWithGoogle() {
        // TODO: integrate GoogleSignIn SDK, then call AuthService
    }

    // MARK: - Navigation

    func continueWithEmail() {
        // TODO: navigate to LoginView (email/password form)
    }

    func goToSignUp() {
        // TODO: navigate to RegisterView
    }
}
