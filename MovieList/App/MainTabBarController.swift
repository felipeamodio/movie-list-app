//
//  MainTabBarController.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 09/03/26.
//

import UIKit

class MainTabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViewControllers()
        setupAppearance()
    }
    
    private func setupViewControllers() {
        // Movies List Tab
        let moviesListVC = MainListViewController(viewModel: MainListViewModel())
        let moviesNavController = UINavigationController(rootViewController: moviesListVC)
        moviesNavController.navigationBar.prefersLargeTitles = true
        moviesNavController.tabBarItem = UITabBarItem(
            title: "Movies",
            image: UIImage(systemName: "film"),
            selectedImage: UIImage(systemName: "film.fill")
        )
        
        // Favorites Tab
        let favoritesVC = FavoritesViewController(viewModel: FavoritesViewModel())
        let favoritesNavController = UINavigationController(rootViewController: favoritesVC)
        favoritesNavController.navigationBar.prefersLargeTitles = true
        favoritesNavController.tabBarItem = UITabBarItem(
            title: "Favorites",
            image: UIImage(systemName: "heart"),
            selectedImage: UIImage(systemName: "heart.fill")
        )
        
        viewControllers = [moviesNavController, favoritesNavController]
    }
    
    private func setupAppearance() {
        tabBar.tintColor = .systemRed
        tabBar.backgroundColor = .white
    }
}
