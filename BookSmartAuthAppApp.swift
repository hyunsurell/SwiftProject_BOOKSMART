import SwiftUI
import FirebaseCore


@main
struct BookSmartAuthApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            AuthFlowView()
        }
    }
}
