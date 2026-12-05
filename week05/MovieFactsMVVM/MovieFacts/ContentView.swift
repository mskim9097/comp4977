//
//  ContentView.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2026-10-08.
//

import SwiftUI
import SwiftData

struct ContentView: View {
   @State private var path = [Movie]()
   @State private var listViewModel = ContentViewModel()
   @Environment(\.modelContext) private var modelContext
   
    var body: some View {
       NavigationStack(path: $path)  {
          List {
              ForEach(listViewModel.movies) { item in
                  NavigationLink(value: item) {
                     Text(item.title)
                  }
              }
              .onDelete { offsets in
                  listViewModel.deleteMovies(at: offsets, using: modelContext)
              }
          }
          .navigationTitle("Movie Facts")
          .navigationDestination(for: Movie.self) { item in
             AddEditMovieView(movie: item)
          }
          .toolbar {
              Button("Add Movie", systemImage: "plus") {
                  let movie = listViewModel.addMovie(using: modelContext)
                  path.append(movie)
              }
          }
       }
    }
}

#Preview {
    ContentView()
}
