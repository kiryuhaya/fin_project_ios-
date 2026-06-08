//
//  FavoritesViewController.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import UIKit

final class FavoritesViewController: UIViewController {
    
    private var movies: [Movie] = []
    
    private let tableView = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Избранное"
        view.backgroundColor = .systemBackground
        
        setupTableView()
        setupObservers()
        
        loadFavorites()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        loadFavorites()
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
        
        view.addSubview(tableView)
        tableView.pinToEdges(of: view)
    }
    
    private func setupObservers() {
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(updateFavorites),
            name: NSNotification.Name("favorites_updated"),
            object: nil
        )
    }
    
    
    @objc private func updateFavorites() {
        loadFavorites()
    }
    
    private func loadFavorites() {
        
        movies = FavoritesService.shared.fetchMovies()
        
        tableView.reloadData()
    }
}


extension FavoritesViewController:
UITableViewDelegate,
UITableViewDataSource {
    
    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        movies.count
    }
    
    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        
        let movie = movies[indexPath.row]
        
        let cell = tableView.dequeueReusableCell(
            withIdentifier: MovieCell.identifier,
            for: indexPath
        ) as! MovieCell
        
        cell.configure(with: movie)
        
        cell.favoriteTapped = { [weak self] in
            
            FavoritesService.shared.toggle(movie: movie)
            
            self?.loadFavorites()
        }
        
        return cell
    }
    
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        
        let movie = movies[indexPath.row]
        
        let vc = MovieDetailsViewController(
            movieId: movie.id
        )
        
        navigationController?.pushViewController(
            vc,
            animated: true
        )
    }
}
