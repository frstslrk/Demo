import SwiftUI

enum AppFactory {
    static func makeRootView() -> some View {
        RootView(router: AppRouter())
    }
}

