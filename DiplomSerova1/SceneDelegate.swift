import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    var coordinator: MainCoordinator?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }

        let window = UIWindow(windowScene: windowScene)
        self.window = window

        let authService = AuthService()
        let moduleBuilder = ModuleBuilder(authService: authService)

        let coordinator = MainCoordinator(
            window: window,
            moduleBuilder: moduleBuilder,
            authService: authService
        )

        self.coordinator = coordinator
        coordinator.start()
    }
}
