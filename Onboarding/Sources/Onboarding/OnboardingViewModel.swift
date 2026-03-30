import Foundation
import Observation

public struct OnboardingViewModelDependencies: Sendable {
    public let isUserUnauthorized: @Sendable () -> Bool
    public let onRequireAuthorization: @Sendable () -> Void

    public init(
        isUserUnauthorized: @escaping @Sendable () -> Bool,
        onRequireAuthorization: @escaping @Sendable () -> Void
    ) {
        self.isUserUnauthorized = isUserUnauthorized
        self.onRequireAuthorization = onRequireAuthorization
    }
}

@Observable
public final class OnboardingViewModel {
    private let dependencies: OnboardingViewModelDependencies

    public init(dependencies: OnboardingViewModelDependencies) {
        self.dependencies = dependencies
    }

    public func onGetStartedTapped() {
        if dependencies.isUserUnauthorized() {
            dependencies.onRequireAuthorization()
        }
    }
}
