import UIKit

final class ModuleBuilder {

    private let adsService: AdsServiceable
    private let authService: AuthServiceable
    private let storage: StorageServiceable

    init(
        adsService: AdsServiceable = AdsService(
            cache: AdsCacheService()
        ),
        authService: AuthServiceable = AuthService(),
        storage: StorageServiceable = StorageService.shared
    ) {
        self.adsService = adsService
        self.authService = authService
        self.storage = storage
    }

    func createCatalogModule() -> CatalogViewController {
        let presenter = CatalogPresenter(
            service: adsService,
            auth: authService,
            storage: storage
        )

        let controller = CatalogViewController(presenter: presenter)
        presenter.view = controller

        controller.tabBarItem = UITabBarItem(
            title: "Каталог",
            image: UIImage(systemName: "list.bullet"),
            tag: 0
        )

        return controller
    }

    func createFavoritesModule() -> FavoritesViewController {
        let controller = FavoritesViewController(
            adsService: adsService,
            authService: authService
        )

        controller.tabBarItem = UITabBarItem(
            title: "Избранное",
            image: UIImage(systemName: "heart"),
            tag: 1
        )

        return controller
    }

    func createCreateAdModule() -> CreateAdViewController {
        let controller = CreateAdViewController(
            adsService: adsService,
            authService: authService
        )

        controller.tabBarItem = UITabBarItem(
            title: "Разместить",
            image: UIImage(systemName: "plus.circle"),
            tag: 2
        )

        return controller
    }

    func createProfileModule() -> ProfileViewController {
        let controller = ProfileViewController()

        let presenter = ProfilePresenter(
            adsService: adsService,
            authService: authService
        )

        presenter.view = controller
        controller.presenter = presenter

        controller.tabBarItem = UITabBarItem(
            title: "Профиль",
            image: UIImage(systemName: "person"),
            tag: 3
        )

        return controller
    }

    func createAuthModule() -> LoginViewController {
        let presenter = AuthPresenter(
            auth: authService,
            storage: storage
        )

        return LoginViewController(presenter: presenter)
    }

    func createAdDetailsModule(ad: Ad) -> AdDetailsViewController {
        AdDetailsViewController(
            ad: ad,
            adsService: adsService,
            authService: authService
        )
    }
}

