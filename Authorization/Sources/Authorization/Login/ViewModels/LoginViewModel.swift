import Foundation
import Observation

@Observable
@MainActor
public final class LoginViewModel {
    public enum State: Equatable, Sendable {
        case idle
        case loading
        case success(AuthUser)
        case error(String)
    }

    public var email: String = ""
    public var password: String = ""
    public var state: State = .idle

    private let dependencies: LoginViewModelDependencies

    public init(dependencies: LoginViewModelDependencies) {
        self.dependencies = dependencies
    }

    public func onLoginTapped() {
        Task { @MainActor [weak self] in
            await self?.login()
        }
    }

    public func onContinueTapped() {
        guard case .success(let user) = state else { return }
        dependencies.onSuccess(user)
    }

    private func login() async {
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let rawPassword = password

        guard !trimmedEmail.isEmpty else {
            state = .error(Strings.Error.emailRequired)
            return
        }
        guard !rawPassword.isEmpty else {
            state = .error(Strings.Error.passwordRequired)
            return
        }

        state = .loading

        do {
            let user = try await dependencies.authRepository.login(email: trimmedEmail, password: rawPassword)
            state = .success(user)
        } catch {
            state = .error((error as? LocalizedError)?.errorDescription ?? error.localizedDescription)
        }
    }
}
