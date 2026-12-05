//
//  Movie.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2025-08-30.
//

import SwiftData
import PhotosUI

@Model
class Movie {
    var title: String = ""
    var year: Int
    var seenAt: Place?
    @Attribute(.externalStorage) var photo: Data?
    
    init(title: String, year: Int, seenAt: Place? = nil) {
        self.title = title
        self.year = year
        self.seenAt = seenAt
    }
}


