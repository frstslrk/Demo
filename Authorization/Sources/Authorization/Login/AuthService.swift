import Foundation
import FirebaseAuth

public struct AuthService: AuthRepository {
    public init() {}

    public func login(email: String, password: String) async throws -> AuthUser {
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedEmail.isEmpty, !password.isEmpty else {
            throw AuthError.invalidCredentials
        }

        return try await signIn(email: trimmedEmail, password: password)
    }

    private func signIn(email: String, password: String) async throws -> AuthUser {
        try await withCheckedThrowingContinuation { continuation in
            Auth.auth().signIn(withEmail: email, password: password) { result, error in
                if let error {
                    continuation.resume(throwing: mapError(error))
                    return
                }

                guard let result else {
                    continuation.resume(throwing: AuthError.invalidCredentials)
                    return
                }

                let userEmail = result.user.email ?? email
                continuation.resume(returning: AuthUser(email: userEmail))
            }
        }
    }

    private func mapError(_ error: Error) -> Error {
        let nsError = error as NSError

        guard let code = AuthErrorCode(rawValue: nsError.code) else {
            return error
        }

        switch code {
        case .wrongPassword, .invalidEmail, .userNotFound, .invalidCredential:
            return AuthError.invalidCredentials
        default:
            return error
        }
    }
}

public enum AuthError: LocalizedError, Sendable {
    case invalidCredentials

    public var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return Strings.Error.invalidCredentials
        }
    }
}
