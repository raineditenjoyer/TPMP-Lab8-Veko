import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let ws = scene as? UIWindowScene,
              let app = UIApplication.shared.delegate as? AppDelegate else { fatalError("AppDelegate LessonStack отсутствует") }
        let window = UIWindow(windowScene: ws)
        let vc = BookingMapViewController(stack: app.lessonStack)
        window.rootViewController = UINavigationController(rootViewController: vc)
        window.makeKeyAndVisible()
        self.window = window
    }
}
