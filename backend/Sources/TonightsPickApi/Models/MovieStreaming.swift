import Fluent
import Foundation

final class MovieStreaming: Model, @unchecked Sendable {
    static let schema = "movie_streamings"

    @ID(key: .id)
    var id: UUID?

    @Parent(key: "movie_id")
    var movie: Movie

    @Parent(key: "streaming_id")
    var streaming: StreamingService

    init() { }

    init(id: UUID? = nil, movieID: UUID, streamingID: UUID) {
        self.id = id
        self.$movie.id = movieID
        self.$streaming.id = genreID
    }
}