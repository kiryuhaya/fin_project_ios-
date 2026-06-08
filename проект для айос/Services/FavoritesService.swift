//
//  FavoritesService.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import Foundation

final class FavoritesService {
    
    static let shared = FavoritesService()
    
    private init() {}
    
    private let moviesKey = "favorite_movies"
    
    func fetchMovies() -> [Movie] {
        
        guard let data = UserDefaults.standard.data(forKey: moviesKey) else {
            return []
        }
        
        do {
            return try JSONDecoder().decode([Movie].self, from: data)
        } catch {
            print("Ошибка декодирования")
            return []
        }
    }
    
    func isFavorite(id: Int) -> Bool {
        fetchMovies().contains(where: { $0.id == id })
    }
    
    func toggle(movie: Movie) {
        
        var movies = fetchMovies()
        
        if let index = movies.firstIndex(where: { $0.id == movie.id }) {
            movies.remove(at: index)
        } else {
            movies.append(movie)
        }
        
        saveMovies(movies)
    }
    
    private func saveMovies(_ movies: [Movie]) {
        
        do {
            let data = try JSONEncoder().encode(movies)
            UserDefaults.standard.set(data, forKey: moviesKey)
        } catch {
            print("Ошибка сохранения")
        }
    }
}
