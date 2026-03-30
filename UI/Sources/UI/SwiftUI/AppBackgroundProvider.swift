import SwiftUI

public struct AppBackgroundProvider: BackgroundProviding {
    public init() {}

    public func makeBackground(blur: CGFloat, dimming: Double) -> AnyView {
        let clampedDimming = min(max(dimming, 0), 1)

        return AnyView(
            GeometryReader { proxy in
                let size = proxy.size

                ZStack {
                    Color.black

                    Image("Background", bundle: .module)
                        .resizable()
                        .scaledToFill()
                        .frame(width: size.width, height: size.height)
                        .scaleEffect(1.06)
                        .blur(radius: blur)
                        .clipped()

                    if clampedDimming > 0 {
                        Color.black
                            .opacity(clampedDimming)
                    }
                }
                .frame(width: size.width, height: size.height)
                .clipped()
            }
        )
    }
}
