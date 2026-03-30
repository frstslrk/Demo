import SwiftUI
import UI

public struct AuthorizationLoginView: View {

    @State private var isSignUpAlertPresented = false
    private let onNext: @Sendable () -> Void
    private let backgroundProvider: any BackgroundProviding

    public init(
        onNext: @escaping @Sendable () -> Void,
        backgroundProvider: any BackgroundProviding = AppBackgroundProvider()
    ) {
        self.onNext = onNext
        self.backgroundProvider = backgroundProvider
    }

    public var body: some View {
        ZStack {
            backgroundProvider.makeBackground(
                blur: Layout.backgroundBlur,
                dimming: Layout.backgroundDimming
            )

            VStack(spacing: 0) {
                Spacer()

                LoginLogoView(width: Layout.logoWidth, height: Layout.logoHeight)
                    .frame(maxWidth: .infinity)
                    .frame(height: Layout.logoGroupHeight)

                Spacer(minLength: Layout.middleSpacing)

                mainContent
            }
            .frame(maxWidth: Layout.contentMaxWidth, maxHeight: .infinity, alignment: .bottom)
            .padding(.horizontal, Layout.horizontalPadding)
            .padding(.top, Layout.topPadding)
            .padding(.bottom, Layout.bottomPadding)
        }
        .navigationBarBackButtonHidden(true)
        .alert(Strings.Login.signUpAlertTitle, isPresented: $isSignUpAlertPresented) {
            Button(Strings.Login.signUpAlertButton, role: .cancel) {}
        } message: {
            Text(Strings.Login.signUpAlertMessage)
        }
        .ignoresSafeArea()
    }

    private var mainContent: some View {
        VStack(alignment: .leading, spacing: Layout.mainContentSpacing) {
            LoginTitleView(width: Layout.titleWidth, height: Layout.titleHeight)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(alignment: .leading, spacing: Layout.buttonGroupSpacing) {
                Button {
                    onNext()
                } label: {
                    ZStack {
                        Text(Strings.Login.cta)
                            .font(.custom(Layout.fontName, size: Layout.primaryFontSize))
                            .fontWeight(.regular)
                            .foregroundStyle(.white)

                        HStack {
                            Spacer()

                            Circle()
                                .fill(Layout.arrowCircleColor.opacity(Layout.arrowCircleOpacity))
                                .frame(width: Layout.arrowCircleSize, height: Layout.arrowCircleSize)
                                .opacity(0)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: Layout.buttonHeight)
                    .padding(.horizontal, Layout.buttonHorizontalPadding)
                    .background(
                        RoundedRectangle(cornerRadius: Layout.buttonCornerRadius)
                            .fill(.white.opacity(Layout.buttonBackgroundOpacity))
                            .blur(radius: 0, opaque: false)
                    )
                    .clipped()
                }
                .buttonStyle(.plain)

                HStack(spacing: Layout.signUpSpacing) {
                    Text(Strings.Login.signUpPrefix)
                        .font(.custom(Layout.fontName, size: Layout.secondaryFontSize))
                        .fontWeight(.regular)
                        .foregroundStyle(Layout.signUpPrefixColor)

                    Button {
                        isSignUpAlertPresented = true
                    } label: {
                        Text(Strings.Login.signUpAction)
                            .font(.custom(Layout.fontName, size: Layout.secondaryFontSize))
                            .fontWeight(.regular)
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                }
                .frame(maxWidth: .infinity)
                .frame(height: Layout.signUpRowHeight)
            }
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
    }
}

extension AuthorizationLoginView {
    private enum Layout {
        static let backgroundBlur: CGFloat = 25
        static let backgroundDimming: Double = 0
        static let contentMaxWidth: CGFloat = 336
        static let middleSpacing: CGFloat = 150
        static let logoGroupHeight: CGFloat = 158
        static let logoWidth: CGFloat = 158
        static let logoHeight: CGFloat = 158
        static let mainContentSpacing: CGFloat = 40
        static let titleWidth: CGFloat = 270
        static let titleHeight: CGFloat = 64
        static let buttonGroupSpacing: CGFloat = 20
        static let horizontalPadding: CGFloat = 24
        static let topPadding: CGFloat = 18
        static let bottomPadding: CGFloat = 80
        static let buttonHeight: CGFloat = 65
        static let buttonHorizontalPadding: CGFloat = 15
        static let buttonBackgroundOpacity: Double = 0.4
        static let buttonCornerRadius: CGFloat = 20
        static let fontName = "Poppins"
        static let primaryFontSize: CGFloat = 16
        static let arrowCircleSize: CGFloat = 41
        static let arrowCircleColor = Color(red: 17 / 255, green: 37 / 255, blue: 42 / 255)
        static let arrowCircleOpacity: Double = 0.9
        static let signUpRowHeight: CGFloat = 18
        static let signUpSpacing: CGFloat = 5
        static let secondaryFontSize: CGFloat = 14
        static let signUpPrefixColor = Color(red: 186 / 255, green: 186 / 255, blue: 186 / 255)
    }
}
