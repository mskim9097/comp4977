//
//  Place.swift
//  MovieFacts
//
//  Created by MINSU KIM on 2026-11-27.
//

import Foundation
import SwiftData

@Model
class Place {
    var name: String = ""
    var city: String = ""
    var movies: [Movie]? = [Movie]()
    
    init(name: String, city: String) {
        self.name = name
        self.city = city
    }
}

