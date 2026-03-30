import SwiftUI

public struct WelcomeMainTitleView: View {
    private let width: CGFloat?
    private let height: CGFloat?
    private let contentMode: ContentMode

    public init(
        width: CGFloat? = nil,
        height: CGFloat? = nil,
        contentMode: ContentMode = .fit
    ) {
        self.width = width
        self.height = height
        self.contentMode = contentMode
    }

    public var body: some View {
        Image("WelcomeMainTitle", bundle: .module)
            .resizable()
            .aspectRatio(contentMode: contentMode)
            .frame(width: width, height: height)
    }
}
