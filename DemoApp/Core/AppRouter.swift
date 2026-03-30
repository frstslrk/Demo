import Foundation
import Observation
import SwiftUI

@Observable
final class AppRouter {
    enum RootRoute: Equatable {
        case splash
        case onboardingWelcome
    }

    var rootRoute: RootRoute = .splash
    var navigationPath: NavigationPath = NavigationPath()

    func splashFinished() {
        rootRoute = .onboardingWelcome
    }

    func showAuthorizationLogin() {
        navigationPath.append(AppRoute.authorizationLogin)
    }

    func showAuthorizationCredentials() {
        navigationPath.append(AppRoute.authorizationCredentials)
    }

    func authorizationCompleted() {
        // For this demo we reset to splash after successful authorization.
        rootRoute = .splash
        navigationPath = NavigationPath()
    }

    func backToSplash() {
        rootRoute = .splash
        navigationPath = NavigationPath()
    }
}

