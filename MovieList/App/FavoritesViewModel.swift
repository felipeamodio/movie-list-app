//
//  FavoritesViewModel.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 09/03/26.
//

import Foundation

protocol FavoritesViewModelProtocol: AnyObject {
    func loadFavorites() -> [Movies]
    func removeFavorite(_ movie: Movies)
    func isFavorite(_ movie: Movies) -> Bool
}

final class FavoritesViewModel: FavoritesViewModelProtocol {
    
    // MARK: - Properties
    private let favoritesManager: FavoritesManagerProtocol
    
    // MARK: - Initialization
    init(favoritesManager: FavoritesManagerProtocol = FavoritesManager.shared) {
        self.favoritesManager = favoritesManager
    }
    
    // MARK: - Public Methods
    
    func loadFavorites() -> [Movies] {
        return favoritesManager.getAllFavorites()
    }
    
    func removeFavorite(_ movie: Movies) {
        favoritesManager.removeFavorite(movie)
    }
    
    func isFavorite(_ movie: Movies) -> Bool {
        return favoritesManager.isFavorite(movie)
    }
}
