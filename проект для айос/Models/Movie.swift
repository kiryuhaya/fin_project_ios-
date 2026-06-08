//
//  Movie.swift
//  проект для айос
//
//  Created by kirill on 09.05.2026.
//

import Foundation

struct Movie: Codable {
    let id: Int
    let title: String
    let posterPath: String?
    let voteAverage: Double
    let releaseDate: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case posterPath = "poster_path"
        case voteAverage = "vote_average"
        case releaseDate = "release_date"
    }
    
    var yearText: String {
        guard let releaseDate = releaseDate, !releaseDate.isEmpty else {
            return "—"
        }
        return String(releaseDate.prefix(4))
    }
}
