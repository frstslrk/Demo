import SwiftUI
import Observation
import Authorization
import Onboarding
import UI

struct RootView: View {
    @Bindable var router: AppRouter

    private var navigationPathBinding: Binding<NavigationPath> {
        Binding(
            get: { router.navigationPath },
            set: { router.navigationPath = $0 }
        )
    }

    var body: some View {
        NavigationStack(path: navigationPathBinding) {
            rootContent
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .authorizationLogin:
                        AuthorizationLoginView(
                            onNext: router.showAuthorizationCredentials,
                            backgroundProvider: AppBackgroundProvider()
                        )
                    case .authorizationCredentials:
                        LoginView(
                            viewModel: makeLoginViewModel(),
                            backgroundProvider: AppBackgroundProvider()
                        )
                    }
                }
                .navigationBarBackButtonHidden(true)
                .ignoresSafeArea()
        }
    }

    @ViewBuilder
    private var rootContent: some View {
        switch router.rootRoute {
        case .splash:
            SplashLoadingView(
                onFinished: router.splashFinished,
                backgroundProvider: AppBackgroundProvider()
            )
        case .onboardingWelcome:
            OnboardingWelcomeView(
                viewModel: makeOnboardingViewModel(),
                backgroundProvider: AppBackgroundProvider()
            )
        }
    }

    private func makeOnboardingViewModel() -> OnboardingViewModel {
        let deps = OnboardingViewModelDependencies(
            isUserUnauthorized: { true },
            onRequireAuthorization: { router.showAuthorizationLogin() }
        )
        return OnboardingViewModel(dependencies: deps)
    }

    private func makeLoginViewModel() -> LoginViewModel {
        let deps = LoginViewModelDependencies(
            authRepository: AuthService(),
            onSuccess: { _ in
                router.authorizationCompleted()
            }
        )
        return LoginViewModel(dependencies: deps)
    }
}

