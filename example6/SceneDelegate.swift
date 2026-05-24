import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let ws = scene as? UIWindowScene,
              let app = UIApplication.shared.delegate as? AppDelegate else {
            fatalError("AppDelegate")
        }
        let window = UIWindow(windowScene: ws)
        window.rootViewController = UINavigationController(rootViewController: StudentsTableController(stack: app.studentsStack))
        window.makeKeyAndVisible()
        self.window = window
    }
}
