import UIKit

final class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupAppearance()
    }

    private func setupAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = AppColors.cardBackground
        appearance.shadowColor = AppColors.border

        let itemAppearance = UITabBarItemAppearance()

        itemAppearance.normal.iconColor = AppColors.textSecondary
        itemAppearance.normal.titleTextAttributes = [
            .foregroundColor: AppColors.textSecondary
        ]

        itemAppearance.selected.iconColor = AppColors.orange
        itemAppearance.selected.titleTextAttributes = [
            .foregroundColor: AppColors.orange
        ]

        appearance.stackedLayoutAppearance = itemAppearance
        appearance.inlineLayoutAppearance = itemAppearance
        appearance.compactInlineLayoutAppearance = itemAppearance

        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
        tabBar.tintColor = AppColors.orange
        tabBar.unselectedItemTintColor = AppColors.textSecondary
    }
}
