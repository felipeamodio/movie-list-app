//
//  NetworkManager.swift
//  MovieList
//
//  Created by Felipe Alves Amodio on 05/03/26.
//

import Foundation

// MARK: - Network Errors
/// Custom errors that can occur during network operations
enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case serverError(statusCode: Int)
}

// MARK: - Protocol
/// Protocol defining network request capabilities
protocol NetworkManagerProtocol {
    func request<T: Decodable>(_ api: API) async throws -> T
}

// MARK: - NetworkManager Implementation
/// Handles all network requests for the application
final class NetworkManager: NetworkManagerProtocol {
    
    // MARK: - Properties
    private let urlSession: URLSession
    private let decoder: JSONDecoder
    
    // MARK: - Initialization
    init(urlSession: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.urlSession = urlSession
        self.decoder = decoder
    }
    
    // MARK: - Public Methods
    /// Performs a network request and decodes the response
    /// - Parameter api: The API endpoint configuration
    /// - Returns: Decoded response of type T
    /// - Throws: NetworkError or URLError
    func request<T: Decodable>(_ api: API) async throws -> T {
        guard let url = api.buildURL() else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = api.method.rawValue
        
        // Set headers
        api.headers.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        return try await performRequest(request)
    }
    
    // MARK: - Private Methods
    /// Executes the URLRequest and decodes the response
    /// - Parameter request: The configured URLRequest
    /// - Returns: Decoded response of type T
    /// - Throws: NetworkError or decoding errors
    private func performRequest<T: Decodable>(_ request: URLRequest) async throws -> T {
        let (data, response) = try await urlSession.data(for: request)
        
        // Validate response
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        // Check status code
        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.serverError(statusCode: httpResponse.statusCode)
        }
        
        // Decode the response
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError
        }
    }
}

