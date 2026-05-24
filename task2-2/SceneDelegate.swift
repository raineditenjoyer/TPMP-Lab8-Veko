import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let ws = scene as? UIWindowScene,
              let app = UIApplication.shared.delegate as? AppDelegate else {
            fatalError()
        }
        let window = UIWindow(windowScene: ws)
        let vc = RegionalBusDashboardViewController(stack: app.busStack)
        window.rootViewController = UINavigationController(rootViewController: vc)
        window.makeKeyAndVisible()
        self.window = window
    }
}
