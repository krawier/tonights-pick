import Fluent
import Foundation

final class MovieGenre: Model, @unchecked Sendable {
    static let schema = "movie_genres"

    @ID(key: .id)
    var id: UUID?

    @Parent(key: "movie_id")
    var movie: Movie

    @Parent(key: "genre_id")
    var genre: Genre

    init() { }

    init(id: UUID? = nil, movieID: UUID, genreID: UUID) {
        self.id = id
        self.$movie.id = movieID
        self.$genre.id = genreID
    }
}