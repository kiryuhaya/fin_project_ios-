import UIKit

final class MainTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTabs()
        setupAppearance()
    }
    
    private func setupTabs() {
        
        let moviesVC = UINavigationController(
            rootViewController: MoviesListViewController()
        )
        
        moviesVC.tabBarItem = UITabBarItem(
            title: "Фильмы",
            image: UIImage(systemName: "film"),
            tag: 0
        )
        
        let favoritesVC = UINavigationController(
            rootViewController: FavoritesViewController()
        )
        
        favoritesVC.tabBarItem = UITabBarItem(
            title: "Избранное",
            image: UIImage(systemName: "heart.fill"),
            tag: 1
        )
        
        viewControllers = [
            moviesVC,
            favoritesVC
        ]
    }
    
    private func setupAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        appearance.backgroundColor = .systemBackground
        
        let itemAppearance = UITabBarItemAppearance()
        
        let normalAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.systemGray2,
            .font: UIFont.systemFont(ofSize: 12, weight: .semibold)
        ]
        
        let selectedAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.label,
            .font: UIFont.systemFont(ofSize: 12, weight: .bold)
        ]
        
        itemAppearance.normal.titleTextAttributes = normalAttributes
        itemAppearance.selected.titleTextAttributes = selectedAttributes
        
        appearance.stackedLayoutAppearance = itemAppearance
        appearance.inlineLayoutAppearance = itemAppearance
        appearance.compactInlineLayoutAppearance = itemAppearance
        
        tabBar.standardAppearance = appearance

    }
}
