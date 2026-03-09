//
//  API.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 05/03/26.
//

import Foundation

/// API endpoint configuration for The Movie Database (TMDB)
enum API {
    // MARK: - Cases
    case popular(page: Int)
    case posterPath(path: String)
    case backdropPath(path: String)
    case search(query: String)
    case movieDetail(id: Int)
    
    // MARK: - Base URL
    /// Returns the appropriate base URL for each endpoint
    var baseURL: String {
        switch self {
        case .posterPath, .backdropPath:
            return "https://image.tmdb.org/t/p/"
        default:
            return "https://api.themoviedb.org/3/"
        }
    }
    
    // MARK: - Endpoint
    /// Returns the specific endpoint path with parameters
    var endpoint: String {
        switch self {
        case let .popular(page):
            return "movie/popular?language=en-US&page=\(page)"
        case let .search(query):
            // URL encode the query to handle special characters and spaces
            let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
            return "search/movie?query=\(encodedQuery)&language=en-US&page=1"
        case let .posterPath(path):
            return "w780\(path)"
        case let .backdropPath(path):
            return "w1280\(path)"
        case let .movieDetail(id):
            return "movie/\(id)?language=en-US"
        }
    }
    
    // MARK: - Headers
    /// Returns the HTTP headers required for authentication
    var headers: [String: String] {
        return [
            "Authorization": "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkZDRhMjA1ZTZhZWFkNmY0MDYyYzBmYjgyYWIzNWYzYiIsIm5iZiI6MTc3MjY0ODM2NS4zNTAwMDAxLCJzdWIiOiI2OWE4NzdhZGI1OGM1YzY4YTZkYjIwYjUiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.PZDlWg5JrSrvtiDgLh-llJfmCccNANpf098cEhirlJQ"
        ]
    }
    
    // MARK: - HTTP Method
    /// Returns the HTTP method for each endpoint
    var method: APIMethod {
        switch self {
        case .popular, .posterPath, .backdropPath, .search, .movieDetail:
            return .get
        }
    }
    
    // MARK: - URL Builder
    /// Constructs the complete URL for the API request
    /// - Returns: Optional URL if the string is valid
    func buildURL() -> URL? {
        return URL(string: baseURL + endpoint)
    }
}
