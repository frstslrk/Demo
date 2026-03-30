import Foundation

public struct LoginViewModelDependencies: Sendable {
    public let authRepository: AuthRepository
    public let onSuccess: @Sendable (AuthUser) -> Void

    public init(
        authRepository: AuthRepository,
        onSuccess: @escaping @Sendable (AuthUser) -> Void
    ) {
        self.authRepository = authRepository
        self.onSuccess = onSuccess
    }
}
