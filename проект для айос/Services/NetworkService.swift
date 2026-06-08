//
//  NetworkService.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import Foundation

final class NetworkService {
    
    static let shared = NetworkService()
    private init() {}
    
    private func request<T: Decodable>(url: URL) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }
        
        do {
            let decoded = try JSONDecoder().decode(T.self, from: data)
            return decoded
        } catch {
            throw error
        }
    }
    
    func fetchPopularMovies(page: Int) async throws -> MovieResponse {
        var components = URLComponents(string: Constants.baseURL + Constants.Endpoints.popularMovies)!
        
        components.queryItems = [
            URLQueryItem(name: "api_key", value: Constants.apiKey),
            URLQueryItem(name: "language", value: Constants.language),
            URLQueryItem(name: "page", value: "\(page)")
        ]
        
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        
        return try await request(url: url)
    }
    
    func searchMovies(query: String, page: Int) async throws -> MovieResponse {
        var components = URLComponents(string: Constants.baseURL + Constants.Endpoints.searchMovies)!
        
        components.queryItems = [
            URLQueryItem(name: "api_key", value: Constants.apiKey),
            URLQueryItem(name: "language", value: Constants.language),
            URLQueryItem(name: "query", value: query),
            URLQueryItem(name: "page", value: "\(page)")
        ]
        
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        
        return try await request(url: url)
    }
    
    func fetchMovieDetails(id: Int) async throws -> MovieDetails {
        let urlString = "\(Constants.baseURL)\(Constants.Endpoints.movieDetails)\(id)?api_key=\(Constants.apiKey)&language=\(Constants.language)"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        return try await request(url: url)
    }
    
    func fetchCredits(id: Int) async throws -> [CastMember] {
        let urlString = "\(Constants.baseURL)\(Constants.Endpoints.movieDetails)\(id)\(Constants.Endpoints.credits)?api_key=\(Constants.apiKey)&language=\(Constants.language)"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let response: CreditsResponse = try await request(url: url)
        return response.cast
    }
}
