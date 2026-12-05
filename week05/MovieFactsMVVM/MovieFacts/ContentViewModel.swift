import Foundation
import Observation
import SwiftData

@MainActor
@Observable
final class ContentViewModel {
    private(set) var movies: [Movie] = []

    func loadMovies(using modelContext: ModelContext) throws {
        movies = try modelContext.fetch(FetchDescriptor<Movie>())
    }

    func addMovie(using modelContext: ModelContext) -> Movie {
        let movie = Movie(title: "", year: 0)
        modelContext.insert(movie)
        movies.append(movie)
        return movie
    }

    func deleteMovies(at offsets: IndexSet, using modelContext: ModelContext) {
        let moviesToDelete = offsets.compactMap { index in
            movies.indices.contains(index) ? movies[index] : nil
        }

        for movie in moviesToDelete {
            modelContext.delete(movie)
        }

        movies.removeAll { movie in
            moviesToDelete.contains { $0 === movie }
        }
    }
}
