//
//  MoviesListViewModel.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import Foundation

@MainActor
final class MoviesListViewModel {

    private(set) var movies: [Movie] = []

    private var currentPage = 1
    private var totalPages = 1
    private var isLoading = false
    private var currentQuery: String?
    private var currentTask: Task<Void, Never>?


    var onDataUpdated: (() -> Void)?
    var onError: ((String) -> Void)?


    func loadInitial() {
        currentTask?.cancel()
        currentPage = 1
        totalPages = 1
        movies.removeAll()
        currentQuery = nil
        currentTask = Task { await loadMovies() }
    }

    func search(query: String) {
        currentTask?.cancel()
        currentTask = Task {
            try? await Task.sleep(nanoseconds: 300_000_000)
            guard !Task.isCancelled else { return }

            currentPage = 1
            totalPages = 1
            movies.removeAll()
            currentQuery = query
            await loadMovies()
        }
    }

    func loadNextPageIfNeeded(currentIndex: Int) {
        guard currentIndex >= movies.count - 5 else { return }
        guard !isLoading, currentPage <= totalPages else { return }
        Task { await loadMovies() }
    }

    func refresh() {
        currentTask?.cancel()
        currentPage = 1
        totalPages = 1
        movies.removeAll()
        currentTask = Task { await loadMovies() }
    }

    private func loadMovies() async {
        guard !isLoading else { return }
        isLoading = true

        do {
            let response: MovieResponse

            if let query = currentQuery, !query.isEmpty {
                response = try await NetworkService.shared.searchMovies(query: query, page: currentPage)
            } else {
                response = try await NetworkService.shared.fetchPopularMovies(page: currentPage)
            }

            guard !Task.isCancelled else {
                isLoading = false
                return
            }

            movies.append(contentsOf: response.results)
            currentPage += 1
            totalPages = response.totalPages

            onDataUpdated?()

        } catch {
            if !Task.isCancelled {
                onError?("Ошибка загрузки фильмов")
            }
        }

        isLoading = false
    }
}
