//
//  MovieDetailsViewController.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import UIKit

final class MovieDetailsViewController: UIViewController {
    
    private let viewModel: MovieDetailsViewModel
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let posterImageView = UIImageView()
    private let titleLabel = UILabel.makeLabel(font: .boldSystemFont(ofSize: 22), lines: 0)
    private let infoLabel = UILabel.makeLabel(font: .systemFont(ofSize: 16), lines: 0)
    private let genresLabel = UILabel.makeLabel(font: .systemFont(ofSize: 14), lines: 0)
    private let overviewLabel = UILabel.makeLabel(font: .systemFont(ofSize: 15), lines: 0)
    private let castLabel = UILabel.makeLabel(font: .systemFont(ofSize: 14), lines: 0)
    
    private let notifyButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Напомнить посмотреть сегодня", for: .normal)
        btn.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        return btn
    }()
    
    init(movieId: Int) {
        self.viewModel = MovieDetailsViewModel(movieId: movieId)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        title = "Детали"
        
        setupUI()
        bind()
        
        viewModel.load()
    }
    
    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.pinToEdges(of: view)
        
        scrollView.addSubview(contentView)
        contentView.pinToEdges(of: scrollView)
        contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor).isActive = true
        
        posterImageView.contentMode = .scaleAspectFit
        
        let stack = UIStackView(arrangedSubviews: [
            posterImageView,
            titleLabel,
            infoLabel,
            genresLabel,
            overviewLabel,
            castLabel,
            notifyButton
        ])
        
        stack.axis = .vertical
        stack.spacing = 12
        
        contentView.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            
            posterImageView.heightAnchor.constraint(equalToConstant: 300)
        ])
        
        notifyButton.addTarget(self, action: #selector(remind), for: .touchUpInside)
    }
    
    private func bind() {
        viewModel.onDataUpdated = { [weak self] in
            self?.configure()
        }
        
        viewModel.onError = { [weak self] message in
            self?.showError(message)
        }
    }
    
    private func configure() {
        guard let movie = viewModel.details else { return }
        
        posterImageView.loadImage(path: movie.posterPath)
        
        titleLabel.text = movie.title
        infoLabel.text = "⭐️ \(movie.voteAverage) • \(movie.yearText)"
        genresLabel.text = "Жанры: \(movie.genresText)"
        overviewLabel.text = movie.overview
        
        let castNames = viewModel.cast.map { $0.name }.joined(separator: ", ")
        castLabel.text = "Актёры: \(castNames)"
    }
    
    @objc private func remind() {
        viewModel.remindToday()
        
        let alert = UIAlertController(
            title: "Готово",
            message: "Напоминание установлено",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Ок", style: .default))
        present(alert, animated: true)
    }
    
    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Ок", style: .default))
        present(alert, animated: true)
    }
    
}
