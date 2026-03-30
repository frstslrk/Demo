import SwiftUI
import UI

public struct SplashLoadingView: View {

    private let onFinished: @Sendable () -> Void
    private let backgroundProvider: any BackgroundProviding

    public init(
        onFinished: @escaping @Sendable () -> Void,
        backgroundProvider: any BackgroundProviding = AppBackgroundProvider()
    ) {
        self.onFinished = onFinished
        self.backgroundProvider = backgroundProvider
    }

    public var body: some View {
        ZStack {
            backgroundProvider.makeBackground(
                blur: Layout.backgroundBlur,
                dimming: Layout.backgroundDimming
            )

            VStack(spacing: Layout.contentSpacing) {
                OnboardingLogoView(width: Layout.logoWidth, height: Layout.logoHeight)
                    .frame(width: Layout.logoWidth, height: Layout.logoHeight)

                Text(Strings.splashSubtitle)
                    .font(.custom(Layout.subtitleFontName, size: Layout.subtitleFontSize))
                    .fontWeight(.regular)
                    .lineSpacing(Layout.subtitleLineHeight - Layout.subtitleFontSize)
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
                    .frame(width: Layout.subtitleWidth, height: Layout.subtitleHeight)
            }
            .padding(.top, Layout.topPadding)
        }
        .task {
            try? await Task.sleep(for: .milliseconds(Layout.delayMilliseconds))
            onFinished()
        }
    }
}

extension SplashLoadingView {
    private enum Layout {
        static let backgroundBlur: CGFloat = 25
        static let backgroundDimming: Double = 0.78
        static let topPadding: CGFloat = 120
        static let contentSpacing: CGFloat = 24
        static let logoWidth: CGFloat = 158
        static let logoHeight: CGFloat = 158
        static let subtitleWidth: CGFloat = 208
        static let subtitleHeight: CGFloat = 18
        static let subtitleFontName = "Poppins"
        static let subtitleFontSize: CGFloat = 14
        static let subtitleLineHeight: CGFloat = 18
        static let delayMilliseconds: UInt64 = 1_200
    }
}
