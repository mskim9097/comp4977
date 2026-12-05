//
//  ContentView.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2025-08-30.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Query var movies: [Movie] = []
    @State private var path = NavigationPath()
    @Environment(\.modelContext) var modelContext
    @State private var searchText = ""
    @State private var sortOrder = [SortDescriptor(\Movie.title)]
    
    var body: some View {
        NavigationStack(path: $path) {
            MovieView(searchString: searchText, sortOrder: sortOrder)
                .navigationTitle("Movie Facts")
                .navigationDestination(for: Movie.self) { item in
                    EditMovieView(movie: item, navigationPath: $path)
                }
                .toolbar {
                    Button("Add Movie", systemImage: "plus", action: add)
                    Menu("Sort", systemImage: "arrow.up.arrow.down") {
                        Picker("Sort", selection: $sortOrder) {
                            Text("Title (A-Z)")
                                .tag([SortDescriptor(\Movie.title, order: .forward)])
                            Text("Title (Z-A)")
                                .tag([SortDescriptor(\Movie.title, order: .reverse)])
                        }
                    }
                    
                }
                .searchable(text: $searchText)
        }
    }
    
    func add() {
        let movie = Movie(title: "", year: 0)
        modelContext.insert(movie)
        path.append(movie)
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
        return ContentView()
            .modelContainer(previewer.container)
    } catch {
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}


