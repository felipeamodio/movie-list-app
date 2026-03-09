//
//  MovieDetailViewModel.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 09/03/26.
//

import Foundation

protocol MovieDetailViewModelProtocol: AnyObject {
    func loadMovieDetails(id: Int) async throws -> MovieDetail
}

final class MovieDetailViewModel: MovieDetailViewModelProtocol {
    
    // MARK: - Properties
    private let networkManager: NetworkManagerProtocol
    
    // MARK: - Initialization
    init(networkManager: NetworkManagerProtocol = NetworkManager()) {
        self.networkManager = networkManager
    }
    
    // MARK: - Public Methods
    func loadMovieDetails(id: Int) async throws -> MovieDetail {
        return try await networkManager.request(.movieDetail(id: id))
    }
}

// MARK: - Models
struct MovieDetail: Codable {
    let id: Int
    let title: String
    let overview: String?
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String?
    let voteAverage: Double?
    let voteCount: Int?
    let runtime: Int?
    let genres: [Genre]?
    let tagline: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case overview
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
        case releaseDate = "release_date"
        case voteAverage = "vote_average"
        case voteCount = "vote_count"
        case runtime
        case genres
        case tagline
    }
}

struct Genre: Codable {
    let id: Int
    let name: String
}
