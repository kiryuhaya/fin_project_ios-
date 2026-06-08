//
//  MovieDetailsViewModel.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import Foundation

@MainActor
final class MovieDetailsViewModel {
    
    private let movieId: Int
    
    
    private(set) var details: MovieDetails?
    private(set) var cast: [CastMember] = []
    
    
    var onDataUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    
    init(movieId: Int) {
        self.movieId = movieId
    }
    
    func load() {
        Task {
            await fetchData()
        }
    }
    
    private func fetchData() async {
        do {
            async let detailsRequest = NetworkService.shared.fetchMovieDetails(id: movieId)
            async let castRequest = NetworkService.shared.fetchCredits(id: movieId)
            
            let (detailsResult, castResult) = try await (detailsRequest, castRequest)
            
            self.details = detailsResult
            self.cast = Array(castResult.prefix(10))
            
            onDataUpdated?()
            
        } catch {
            onError?("Ошибка загрузки деталей фильма")
        }
    }
    
    func remindToday() {
        guard let title = details?.title else { return }
        NotificationService.shared.scheduleNotification(movieTitle: title)
    }
}
