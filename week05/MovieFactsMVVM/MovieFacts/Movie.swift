//
//  Movie.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2026-10-08.
//

import SwiftData

@Model
class Movie {
    var title: String
    var year: Int = 0

    init(title: String, year: Int) {
        self.title = title
        self.year = year
    }
}
