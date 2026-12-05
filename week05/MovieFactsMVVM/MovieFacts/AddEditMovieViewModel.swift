import Observation

@Observable
final class AddEditMovieViewModel {
    private let movie: Movie

    var title: String {
       // didSet is a property observer that automatically runs
       // a custom block of code immediately after a property's
       // value changes
        didSet { movie.title = title }
    }

    var yearText: String {
        didSet { movie.year = Int(yearText) ?? 0 }
    }

    init(movie: Movie) {
        self.movie = movie
        title = movie.title
        yearText = movie.year == 0 ? "" : String(movie.year)
    }
}
