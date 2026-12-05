//
//  AddEditMovieView.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2026-10-08.
//

import SwiftUI
import SwiftData

struct AddEditMovieView: View {
   @State private var viewModel: AddEditMovieViewModel

   init(movie: Movie) {
      _viewModel = State(initialValue: AddEditMovieViewModel(movie: movie))
   }
   
    var body: some View {
       Form {
          Section {
             TextField("Title", text: $viewModel.title)
                  .textContentType(.name)
             
             TextField("Year", text: $viewModel.yearText)
             .textContentType(.birthdateYear)
             .keyboardType(.numberPad)
          }
       }

    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Movie.self, configurations: config)
    let sampleMovie = Movie(title: "Inception", year: 2010)
    
    return AddEditMovieView(movie: sampleMovie)
        .modelContainer(container)
}
