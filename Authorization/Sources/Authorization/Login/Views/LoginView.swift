import SwiftUI
import Observation
import UI

public struct LoginView: View {

    @Bindable private var viewModel: LoginViewModel
    private let backgroundProvider: any BackgroundProviding

    public init(
        viewModel: LoginViewModel,
        backgroundProvider: any BackgroundProviding = AppBackgroundProvider()
    ) {
        self.viewModel = viewModel
        self.backgroundProvider = backgroundProvider
    }

    public var body: some View {
        ZStack {
            backgroundProvider.makeBackground(
                blur: Layout.backgroundBlur,
                dimming: Layout.backgroundDimming
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer(minLength: Layout.topOuterSpacer)

                mainContent
            }
            .frame(maxWidth: Layout.contentMaxWidth, maxHeight: .infinity, alignment: .bottom)
            .padding(.horizontal, Layout.horizontalPadding)
            .padding(.top, Layout.topPadding)
            .padding(.bottom, Layout.bottomPadding)
        }
        .navigationBarBackButtonHidden(true)
    }

    @ViewBuilder
    private var contentForState: some View {
        switch viewModel.state {
        case .idle:
            EmptyView()
        case .loading:
            EmptyView()
        case .success:
            successView
        case .error(let message):
            errorView(message: message)
        }
    }

    private var successView: some View {
        VStack(spacing: Layout.successSpacing) {
            Text(Strings.success)
                .foregroundStyle(.green.opacity(Layout.successOpacity))
                .font(.headline)

            Button {
                viewModel.onContinueTapped()
            } label: {
                Text(Strings.continue)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
        }
        .padding(.top, Layout.successTopPadding)
    }

    private func errorView(message: String) -> some View {
        Text(message)
            .foregroundStyle(.red.opacity(Layout.errorOpacity))
            .font(.footnote)
            .multilineTextAlignment(.leading)
    }

    private var mainContent: some View {
        VStack(spacing: Layout.outerContentSpacing) {
            VStack(spacing: Layout.headerBlockSpacing) {
                header

                AuthTitleView(width: Layout.titleWidth, height: Layout.titleHeight)
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: Layout.headerSectionMinHeight, alignment: .top)

            VStack(alignment: .leading, spacing: Layout.formSectionSpacing) {
                VStack(spacing: Layout.fieldGroupSpacing) {
                    TextField(
                        "",
                        text: $viewModel.email,
                        prompt: Text(Strings.loginPlaceholder)
                            .foregroundStyle(Layout.fieldPlaceholderColor)
                    )
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.plain)
                    .foregroundStyle(.white)
                    .tint(.white)
                    .padding(.vertical, Layout.fieldVerticalPadding)
                    .padding(.horizontal, Layout.firstFieldHorizontalPadding)
                    .frame(height: Layout.fieldHeight)
                    .background(Layout.fieldBackgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: Layout.fieldCornerRadius, style: .continuous)
                            .stroke(Layout.fieldBorderColor, lineWidth: Layout.fieldBorderWidth)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: Layout.fieldCornerRadius, style: .continuous))

                    SecureField(
                        "",
                        text: $viewModel.password,
                        prompt: Text(Strings.passwordPlaceholder)
                            .foregroundStyle(Layout.fieldPlaceholderColor)
                    )
                    .textFieldStyle(.plain)
                    .foregroundStyle(.white)
                    .tint(.white)
                    .padding(.vertical, Layout.fieldVerticalPadding)
                    .padding(.leading, Layout.firstFieldHorizontalPadding)
                    .padding(.trailing, Layout.passwordTrailingPadding)
                    .frame(height: Layout.fieldHeight)
                    .background(Layout.fieldBackgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: Layout.fieldCornerRadius, style: .continuous)
                            .stroke(Layout.fieldBorderColor, lineWidth: Layout.fieldBorderWidth)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: Layout.fieldCornerRadius, style: .continuous))
                }

                Button {
                    // placeholder per mock
                } label: {
                    Text(Strings.forgotPassword)
                        .font(.custom(Layout.fontName, size: Layout.captionFontSize))
                        .fontWeight(.regular)
                        .foregroundStyle(Layout.forgotPasswordColor)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity, alignment: .topLeading)

            VStack(spacing: Layout.actionSectionSpacing) {
                contentForState
                    .frame(maxWidth: .infinity, alignment: .topLeading)

                Button {
                    viewModel.onLoginTapped()
                } label: {
                    Text(viewModel.state == .loading ? Strings.loading : Strings.continue)
                        .font(.custom(Layout.fontName, size: Layout.bodyFontSize))
                        .fontWeight(.regular)
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: Layout.buttonHeight)
                        .padding(.horizontal, Layout.buttonHorizontalPadding)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: Layout.buttonCornerRadius, style: .continuous))
                }
                .buttonStyle(.plain)
                .disabled(viewModel.state == .loading)
            }
            .frame(maxWidth: .infinity, alignment: .topLeading)
        }
        .frame(maxWidth: Layout.contentMaxWidth)
    }

    private var header: some View {
        AuthLogoView(width: Layout.headerWidth, height: Layout.headerHeight)
            .frame(maxWidth: .infinity)
    }
}

#Preview {
    LoginView(
        viewModel: LoginViewModel(
            dependencies: LoginViewModelDependencies(
                authRepository: AuthService(),
                onSuccess: { _ in }
            )
        ),
        backgroundProvider: AppBackgroundProvider()
    )
}

extension LoginView {
    private enum Layout {
        static let backgroundBlur: CGFloat = 25
        static let backgroundDimming: Double = 0.55
        static let topOuterSpacer: CGFloat = 80
        static let outerContentSpacing: CGFloat = 120
        static let contentMaxWidth: CGFloat = 316
        static let headerSectionMinHeight: CGFloat = 220
        static let headerBlockSpacing: CGFloat = 120
        static let titleWidth: CGFloat = 276
        static let titleHeight: CGFloat = 80
        static let formSectionSpacing: CGFloat = 20
        static let fieldGroupSpacing: CGFloat = 15
        static let fieldHeight: CGFloat = 58
        static let fieldVerticalPadding: CGFloat = 18
        static let firstFieldHorizontalPadding: CGFloat = 30
        static let passwordTrailingPadding: CGFloat = 20
        static let fieldCornerRadius: CGFloat = 20
        static let fieldBorderWidth: CGFloat = 1
        static let fieldBackgroundColor = Color(red: 7 / 255, green: 7 / 255, blue: 7 / 255)
        static let fieldBorderColor = Color(red: 52 / 255, green: 52 / 255, blue: 52 / 255)
        static let fieldPlaceholderColor = Color(red: 162 / 255, green: 162 / 255, blue: 162 / 255)
        static let forgotPasswordColor = Color(red: 186 / 255, green: 186 / 255, blue: 186 / 255)
        static let horizontalPadding: CGFloat = 24
        static let topPadding: CGFloat = 18
        static let bottomPadding: CGFloat = 80
        static let buttonHeight: CGFloat = 65
        static let buttonHorizontalPadding: CGFloat = 15
        static let buttonCornerRadius: CGFloat = 20
        static let actionSectionSpacing: CGFloat = 12
        static let successSpacing: CGFloat = 12
        static let successOpacity: Double = 0.95
        static let errorOpacity: Double = 0.9
        static let successTopPadding: CGFloat = 8
        static let headerWidth: CGFloat = 155
        static let headerHeight: CGFloat = 36
        static let fontName = "Poppins"
        static let bodyFontSize: CGFloat = 16
        static let captionFontSize: CGFloat = 14
    }
}
