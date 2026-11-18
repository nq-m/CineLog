import SwiftUI
import FirebaseCore

@main
struct CineLogApp: App {
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
