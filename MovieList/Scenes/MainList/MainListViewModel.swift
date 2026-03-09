//
//  MainListViewModel.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 05/03/26.
//

import Foundation

protocol MainListViewModelProtocol: AnyObject {
    func loadData() async throws -> [Movies]
    func searchMovies(query: String) async throws -> [Movies]
}

// final because no one will use it as a superclass
final class MainListViewModel: MainListViewModelProtocol {
    
    // MARK: - Properties
    private let networkManager: NetworkManagerProtocol
    
    // MARK: - Initialization
    init(networkManager: NetworkManagerProtocol = NetworkManager()) {
        self.networkManager = networkManager
    }
    
    // MARK: - Public Methods
    func loadData() async throws -> [Movies] {
        return try await requestPopularFilms()
    }
    
    func searchMovies(query: String) async throws -> [Movies] {
        // Don't search if query is empty
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else {
            return []
        }
        return try await requestSearchResults(query: query)
    }
}

// MARK: - Private Methods
extension MainListViewModel {
    private func requestPopularFilms() async throws -> [Movies] {
        let response: PopularFilmsResponse = try await networkManager.request(.popular(page: 1))
        return response.results
    }
    
    private func requestSearchResults(query: String) async throws -> [Movies] {
        let response: SearchMoviesResponse = try await networkManager.request(.search(query: query))
        return response.results
    }
}

// MARK: - Models
struct Movies: Codable {
    let id: Int
    let title: String
    let posterPath: String?
    let overview: String?
    let releaseDate: String?
    let voteAverage: Double?
    let voteCount: Int?
    let backdropPath: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case posterPath = "poster_path"
        case overview
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case backdropPath = "backdrop_path"
    }
}

struct PopularFilmsResponse: Codable {
    let results: [Movies]
}
struct SearchMoviesResponse: Codable {
    let results: [Movies]
}

