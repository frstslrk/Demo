import Foundation

public protocol AuthRepository: Sendable {
    func login(email: String, password: String) async throws -> AuthUser
}
