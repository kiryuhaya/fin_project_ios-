//
//  MovieDetails.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import Foundation

struct MovieDetails: Codable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let voteAverage: Double
    let releaseDate: String?
    let genres: [Genre]
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case overview
        case posterPath = "poster_path"
        case voteAverage = "vote_average"
        case releaseDate = "release_date"
        case genres
    }
    
    var yearText: String {
        guard let releaseDate = releaseDate, !releaseDate.isEmpty else {
            return "—"
        }
        return String(releaseDate.prefix(4))
    }
    
    var genresText: String {
        genres.map { $0.name }.joined(separator: ", ")
    }
}
