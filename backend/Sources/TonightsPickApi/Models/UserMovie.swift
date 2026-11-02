import Fluent
import Foundation

final class UserMovie: Model, @unchecked Sendable {
    static let schema = "user_movie"

    @ID(key: .id)
    var id: UUID?

    @Parent(key: "movie_id")
    var movie: Movie

    @Parent(key: "streamiuser_id")
    var user: User

    @Field(key: "status")
    var user: toWatch | watched

    @Field(key: "updated_at")
    var updated_at: Date

    init() { }

    init(id: UUID? = nil, movieID: UUID, userID: UUID) {
        self.id = id
        self.$movie.id = movieID
        self.$streaming.id = genreID
    }
}