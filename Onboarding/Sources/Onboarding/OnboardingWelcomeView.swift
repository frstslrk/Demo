import SwiftUI
import UI

public struct OnboardingWelcomeView: View {

    @State private var viewModel: OnboardingViewModel
    private let backgroundProvider: any BackgroundProviding

    public init(
        viewModel: OnboardingViewModel,
        backgroundProvider: any BackgroundProviding = AppBackgroundProvider()
    ) {
        _viewModel = State(initialValue: viewModel)
        self.backgroundProvider = backgroundProvider
    }

    public var body: some View {
        ZStack {
            backgroundProvider.makeBackground(
                blur: Layout.backgroundBlur,
                dimming: Layout.backgroundDimming
            )

            VStack(alignment: .leading, spacing: 0) {
                header
                Spacer()
            }
            .frame(maxWidth: Layout.contentMaxWidth, maxHeight: .infinity, alignment: .top)
            .padding(.horizontal, Layout.horizontalPadding)
            .padding(.top, Layout.topPadding)

            VStack(spacing: 0) {
                Spacer(minLength: Layout.middleSpacerMinLength)
                mainContent
            }
            .frame(maxWidth: Layout.contentMaxWidth, maxHeight: .infinity, alignment: .bottom)
            .padding(.horizontal, Layout.horizontalPadding)
            .padding(.bottom, Layout.bottomPadding)
        }
    }

    private var header: some View {
        WelcomeLogoView(width: Layout.headerWidth, height: Layout.headerHeight)
            .frame(width: Layout.headerWidth, height: Layout.headerHeight)
    }

    private var mainContent: some View {
        VStack(alignment: .leading, spacing: Layout.mainContentSpacing) {
            WelcomeMainTitleView()
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: Layout.mainTitleHeight, alignment: .leading)

            VStack(spacing: Layout.buttonGroupSpacing) {
                Button {
                    viewModel.onGetStartedTapped()
                } label: {
                    ZStack {
                        Text(Strings.getStarted)
                            .font(.custom(Layout.fontName, size: Layout.primaryFontSize))
                            .fontWeight(.regular)
                            .foregroundStyle(.white)

                        HStack {
                            Spacer()

                            Image(systemName: "arrow.right")
                                .font(.system(size: Layout.arrowIconSize, weight: .semibold))
                                .foregroundStyle(.white)
                                .frame(width: Layout.arrowCircleSize, height: Layout.arrowCircleSize)
                                .background(Layout.arrowCircleColor.opacity(Layout.arrowCircleOpacity))
                                .clipShape(Circle())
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

                Text(Strings.subtitle)
                    .font(.custom(Layout.fontName, size: Layout.secondaryFontSize))
                    .fontWeight(.regular)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(
                        LinearGradient(
                            stops: [
                                .init(color: .white.opacity(0.4), location: 0.0137),
                                .init(color: .white.opacity(0.8), location: 0.5027),
                                .init(color: .white.opacity(0.4), location: 1.0)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(maxWidth: .infinity)
                    .frame(height: Layout.subtitleHeight)
            }
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity)
    }
}

extension OnboardingWelcomeView {
    private enum Layout {
        static let backgroundBlur: CGFloat = 20
        static let backgroundDimming: Double = 0.1
        static let contentMaxWidth: CGFloat = 343
        static let horizontalPadding: CGFloat = 24
        static let topPadding: CGFloat = 80
        static let bottomPadding: CGFloat = 80
        static let middleSpacerMinLength: CGFloat = 254
        static let mainContentSpacing: CGFloat = 40
        static let mainTitleHeight: CGFloat = 300
        static let buttonGroupSpacing: CGFloat = 20
        static let buttonHeight: CGFloat = 65
        static let buttonHorizontalPadding: CGFloat = 15
        static let buttonBackgroundOpacity: Double = 0.4
        static let buttonCornerRadius: CGFloat = 20
        static let fontName = "Poppins"
        static let primaryFontSize: CGFloat = 16
        static let arrowCircleSize: CGFloat = 41
        static let arrowIconSize: CGFloat = 16
        static let arrowCircleColor = Color(red: 17 / 255, green: 37 / 255, blue: 42 / 255)
        static let arrowCircleOpacity: Double = 0.9
        static let subtitleHeight: CGFloat = 18
        static let secondaryFontSize: CGFloat = 14
        static let headerWidth: CGFloat = 343
        static let headerHeight: CGFloat = 34
    }
}
