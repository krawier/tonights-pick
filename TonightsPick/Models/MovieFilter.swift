import Foundation

struct MovieFilter {
    var genres: Set<String> = []
    var eras: Set<String> = []
    var streaming: Set<String> = []

    /// No chips = no filters
    /// In a category: just one hit Across multiple: all must match
    func matches(_ movie: Movie) -> Bool {
        let genreOK = genres.isEmpty || movie.genres.contains { genres.contains($0) }
        let eraOK = eras.isEmpty || eras.contains(movie.era)
        let streamingOK = streaming.isEmpty || movie.streaming.contains { streaming.contains($0) }
        return genreOK && eraOK && streamingOK
    }
}