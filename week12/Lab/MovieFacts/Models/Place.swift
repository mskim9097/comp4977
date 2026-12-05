//
//  Place.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2026-11-27.
//

import Foundation
import SwiftData

@Model
class Place {
   var name: String = ""
   var city: String = ""
   var latitude: Double = 0.0
   var longitude: Double = 0.0
   var movies: [Movie]? = [Movie]()
   
   init(name: String, city: String, latitude: Double = 0.0, longitude: Double = 0.0) {
      self.name = name
      self.city = city
      self.latitude = latitude
      self.longitude = longitude
   }
}

