//
//  FavoritesManager.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 09/03/26.
//

import Foundation

protocol FavoritesManagerProtocol {
    func addFavorite(_ movie: Movies)
    func removeFavorite(_ movie: Movies)
    func isFavorite(_ movie: Movies) -> Bool
    func getAllFavorites() -> [Movies]
    func toggleFavorite(_ movie: Movies)
}

final class FavoritesManager: FavoritesManagerProtocol {
    
    // MARK: - Properties
    static let shared = FavoritesManager()
    private let userDefaults = UserDefaults.standard
    private let favoritesKey = "favoriteMovies"
    
    // Notification for favorites updates
    static let favoritesDidChangeNotification = Notification.Name("FavoritesDidChange")
    
    // MARK: - Initialization
    private init() {}
    
    // MARK: - Public Methods
    
    /// Add a movie to favorites
    func addFavorite(_ movie: Movies) {
        var favorites = getAllFavorites()
        
        // Check if already exists
        guard !favorites.contains(where: { $0.id == movie.id }) else {
            return
        }
        
        favorites.append(movie)
        saveFavorites(favorites)
        postFavoritesChangedNotification()
    }
    
    /// Remove a movie from favorites
    func removeFavorite(_ movie: Movies) {
        var favorites = getAllFavorites()
        favorites.removeAll { $0.id == movie.id }
        saveFavorites(favorites)
        postFavoritesChangedNotification()
    }
    
    /// Check if a movie is in favorites
    func isFavorite(_ movie: Movies) -> Bool {
        let favorites = getAllFavorites()
        return favorites.contains(where: { $0.id == movie.id })
    }
    
    /// Get all favorite movies
    func getAllFavorites() -> [Movies] {
        guard let data = userDefaults.data(forKey: favoritesKey) else {
            return []
        }
        
        do {
            let favorites = try JSONDecoder().decode([Movies].self, from: data)
            return favorites
        } catch {
            print("Error decoding favorites: \(error)")
            return []
        }
    }
    
    /// Toggle favorite status
    func toggleFavorite(_ movie: Movies) {
        if isFavorite(movie) {
            removeFavorite(movie)
        } else {
            addFavorite(movie)
        }
    }
    
    // MARK: - Private Methods
    
    private func saveFavorites(_ favorites: [Movies]) {
        do {
            let data = try JSONEncoder().encode(favorites)
            userDefaults.set(data, forKey: favoritesKey)
        } catch {
            print("Error encoding favorites: \(error)")
        }
    }
    
    private func postFavoritesChangedNotification() {
        NotificationCenter.default.post(name: FavoritesManager.favoritesDidChangeNotification, object: nil)
    }
}
