//
//  MovieView.swift
//  MovieFacts
//
//  Created by MINSU KIM on 2026-11-27.
//

import SwiftUI
import SwiftData

struct MovieView: View {
    @Query var movies: [Movie]
    @Environment(\.modelContext) var modelContext
    
    init(searchString: String = "", sortOrder: [SortDescriptor<Movie>] = []) {
        _movies = Query(filter: #Predicate { movie in
            if searchString.isEmpty {
                true
            } else {
                movie.title.localizedStandardContains(searchString)
            }
        }, sort: sortOrder)
    }
    
    
    
    var body: some View {
        List {
            ForEach(movies) { movie in
                NavigationLink(value: movie) {
                    Text(movie.title)
                }
            }
            .onDelete(perform: delete)
        }
    }
    
    func delete(at offsets: IndexSet) {
        for offset in offsets {
            let item = movies[offset]
            modelContext.delete(item)
        }
    }
}

#Preview {
    do {
        let previewer = try Previewer()
        return MovieView()
            .modelContainer(previewer.container)
    } catch {
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}

