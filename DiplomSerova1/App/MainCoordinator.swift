import UIKit

final class MainCoordinator {

    private let window: UIWindow
    private let moduleBuilder: ModuleBuilder
    private let authService: AuthServiceable
    private let tabBarController = MainTabBarController()

    private weak var catalogViewController: CatalogViewController?
    private var isShowingAuth = false

    init(
        window: UIWindow,
        moduleBuilder: ModuleBuilder,
        authService: AuthServiceable
    ) {
        self.window = window
        self.moduleBuilder = moduleBuilder
        self.authService = authService
    }

    func start() {
        let catalogController = moduleBuilder.createCatalogModule()
        let catalogNavigation = makeNavigationController(
            with: catalogController
        )
        catalogViewController = catalogController

        catalogController.onSelectAd = {
            [weak self, weak catalogNavigation] ad in

            guard let navigation = catalogNavigation else { return }
            self?.showAdDetails(ad, in: navigation)
        }

        let favoritesController = moduleBuilder.createFavoritesModule()
        let favoritesNavigation = makeNavigationController(
            with: favoritesController
        )

        favoritesController.onSelectAd = {
            [weak self, weak favoritesNavigation] ad in

            guard let navigation = favoritesNavigation else { return }
            self?.showAdDetails(ad, in: navigation)
        }

        let createAdController = moduleBuilder.createCreateAdModule()
        let createAdNavigation = makeNavigationController(
            with: createAdController
        )

        createAdController.onPublished = { [weak self] in
            guard let self = self else { return }

            self.catalogViewController?.reloadAds()
            self.tabBarController.selectedIndex = 0
        }

        let profileController = moduleBuilder.createProfileModule()
        let profileNavigation = makeNavigationController(
            with: profileController
        )

        profileController.onLogout = { [weak self] in
            DispatchQueue.main.async {
                self?.showAuthIfNeeded()
            }
        }

        tabBarController.viewControllers = [
            catalogNavigation,
            favoritesNavigation,
            createAdNavigation,
            profileNavigation
        ]

        window.rootViewController = tabBarController
        window.makeKeyAndVisible()

        DispatchQueue.main.async { [weak self] in
            self?.showAuthIfNeeded()
        }
    }

    private func showAdDetails(
        _ ad: Ad,
        in navigationController: UINavigationController
    ) {
        let controller = moduleBuilder.createAdDetailsModule(ad: ad)
        navigationController.pushViewController(controller, animated: true)
    }

    private func showAuthIfNeeded() {
        guard authService.currentUserId == nil,
              !isShowingAuth,
              tabBarController.presentedViewController == nil else {
            return
        }

        isShowingAuth = true

        let controller = moduleBuilder.createAuthModule()

        controller.onSuccess = { [weak self] in
            guard let self = self else { return }

            self.tabBarController.dismiss(animated: true) {
                self.isShowingAuth = false
                self.catalogViewController?.reloadAds()
            }
        }

        let navigation = makeNavigationController(with: controller)
        navigation.modalPresentationStyle = .fullScreen
        navigation.isModalInPresentation = true

        tabBarController.present(navigation, animated: true)
    }

    private func makeNavigationController(
        with rootViewController: UIViewController
    ) -> UINavigationController {
        let navigation = UINavigationController(
            rootViewController: rootViewController
        )

        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = AppColors.catalogBackground
        appearance.shadowColor = AppColors.border
        appearance.titleTextAttributes = [
            .foregroundColor: AppColors.textPrimary
        ]

        navigation.navigationBar.standardAppearance = appearance
        navigation.navigationBar.scrollEdgeAppearance = appearance
        navigation.navigationBar.compactAppearance = appearance
        navigation.navigationBar.tintColor = AppColors.orange
        navigation.tabBarItem = rootViewController.tabBarItem

        return navigation
    }
}
