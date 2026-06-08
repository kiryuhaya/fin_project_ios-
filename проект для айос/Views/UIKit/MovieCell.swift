//
//  MovieCell.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import UIKit

final class MovieCell: UITableViewCell {
    
    static let identifier = "MovieCell"
    
    var favoriteTapped: (() -> Void)?
    
    private let posterImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 10
        return iv
    }()
    
    private let titleLabel = UILabel.makeLabel(
        font: .boldSystemFont(ofSize: 16),
        lines: 2
    )
    
    private let ratingLabel = UILabel.makeLabel(
        font: .systemFont(ofSize: 14)
    )
    
    private let yearLabel = UILabel.makeLabel(
        font: .systemFont(ofSize: 14)
    )
    
    private let favoriteButton: UIButton = {
        let button = UIButton(type: .system)
        return button
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    private func setup() {
        
        backgroundColor = .clear
        selectionStyle = .none
        
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 16
        
        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            ratingLabel,
            yearLabel
        ])
        
        stack.axis = .vertical
        stack.spacing = 6
        
        contentView.addSubviews(
            posterImageView,
            stack,
            favoriteButton
        )
        
        posterImageView.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false
        favoriteButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            
            posterImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            posterImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            posterImageView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),
            posterImageView.widthAnchor.constraint(equalToConstant: 80),
            
            stack.leadingAnchor.constraint(equalTo: posterImageView.trailingAnchor, constant: 12),
            stack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            stack.trailingAnchor.constraint(equalTo: favoriteButton.leadingAnchor, constant: -8),
            
            favoriteButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            favoriteButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            favoriteButton.widthAnchor.constraint(equalToConstant: 40)
        ])
        
        favoriteButton.addTarget(
            self,
            action: #selector(favoritePressed),
            for: .touchUpInside
        )
    }
    
    func configure(with movie: Movie) {
        
        titleLabel.text = movie.title
        ratingLabel.text = "⭐️ \(movie.voteAverage)"
        yearLabel.text = movie.yearText
        
        posterImageView.loadImage(path: movie.posterPath)
        
        updateFavoriteButton(movie: movie)
    }
    
    private func updateFavoriteButton(movie: Movie) {
        
        let isFavorite = FavoritesService.shared.isFavorite(id: movie.id)
        
        let imageName = isFavorite
        ? "heart.fill"
        : "heart"
        
        favoriteButton.setImage(
            UIImage(systemName: imageName),
            for: .normal
        )
    }
    
    @objc private func favoritePressed() {
        favoriteTapped?()
    }
}
