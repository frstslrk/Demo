import SwiftUI

public protocol BackgroundProviding {
    func makeBackground(blur: CGFloat, dimming: Double) -> AnyView
}
