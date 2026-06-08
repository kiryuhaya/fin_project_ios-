//
//  MoviesListViewController.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import UIKit

final class MoviesListViewController: UIViewController, UISearchControllerDelegate {

    private let viewModel = MoviesListViewModel()

    private let tableView = UITableView()
    private let refreshControl = UIRefreshControl()
    private let searchController = UISearchController(searchResultsController: nil)

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Фильмы"
        view.backgroundColor = .systemBackground

        setupTableView()
        setupSearch()
        bindViewModel()

        viewModel.loadInitial()
    }


    private func setupTableView() {

        tableView.register(
            MovieCell.self,
            forCellReuseIdentifier: MovieCell.identifier
        )

        tableView.delegate = self
        tableView.dataSource = self

        tableView.separatorStyle = .none
        tableView.rowHeight = 120

        refreshControl.addTarget(
            self,
            action: #selector(refresh),
            for: .valueChanged
        )

        tableView.refreshControl = refreshControl

        view.addSubview(tableView)
        tableView.pinToEdges(of: view)
    }

    private func setupSearch() {
        navigationItem.searchController = searchController
        searchController.searchBar.placeholder = "Поиск фильмов"
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchResultsUpdater = self
        searchController.delegate = self  
    }

    private func bindViewModel() {

        viewModel.onDataUpdated = { [weak self] in
            self?.refreshControl.endRefreshing()
            self?.tableView.reloadData()
        }

        viewModel.onError = { [weak self] message in
            self?.refreshControl.endRefreshing()
            self?.showError(message)
        }
    }


    @objc private func refresh() {
        viewModel.refresh()
    }

    private func showError(_ message: String) {

        let alert = UIAlertController(
            title: "Ошибка",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "Ок", style: .default)
        )

        present(alert, animated: true)
    }
}

extension MoviesListViewController:
    UITableViewDelegate,
    UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        viewModel.movies.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let movie = viewModel.movies[indexPath.row]

        let cell = tableView.dequeueReusableCell(
            withIdentifier: MovieCell.identifier,
            for: indexPath
        ) as! MovieCell

        cell.configure(with: movie)

        cell.favoriteTapped = { [weak self] in

            FavoritesService.shared.toggle(movie: movie)

            tableView.reloadRows(
                at: [indexPath],
                with: .automatic
            )

            NotificationCenter.default.post(
                name: NSNotification.Name("favorites_updated"),
                object: nil
            )
        }

        viewModel.loadNextPageIfNeeded(currentIndex: indexPath.row)

        return cell
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {

        let movie = viewModel.movies[indexPath.row]

        let vc = MovieDetailsViewController(movieId: movie.id)

        navigationController?.pushViewController(vc, animated: true)
    }
}


extension MoviesListViewController: UISearchResultsUpdating {

    func updateSearchResults(for searchController: UISearchController) {
        guard searchController.isActive else { return }
        
        let text = searchController.searchBar.text?.trimmingCharacters(in: .whitespaces) ?? ""
        
        guard !text.isEmpty else { return }
        
        viewModel.search(query: text)
    }
}
