import SwiftUI
import FirebaseCore
import FirebaseAuth

class AppDelegate: NSObject, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil
    ) -> Bool {

        FirebaseApp.configure()
        return true
    }
}

@main
struct MiTuxtlaApp: App {

    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @AppStorage("estaLogeado") var estaLogeado = false

    var body: some Scene {
        WindowGroup {
            if estaLogeado || Auth.auth().currentUser != nil {
                Principal()
            } else {
                Inicio()
            }
        }
        .environment(\.locale, Locale(identifier: "es"))
    }
}
