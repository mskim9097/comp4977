//
//  Previewer.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2025-08-30.
//

import SwiftData

@MainActor
struct Previewer {
   let container: ModelContainer
   let place: Place
   let movie: Movie
   
   init() throws {
      let config = ModelConfiguration(isStoredInMemoryOnly: true)
      container = try ModelContainer(for: Movie.self, configurations: config)
      place = Place(name: "Rio Theatre", city: "Vancouver", latitude: 49.2621919, longitude: -123.0730268)
      movie = Movie(title: "Alice in woderland", year: 1951, seenAt: place)
      
      container.mainContext.insert(movie)
   }
}
