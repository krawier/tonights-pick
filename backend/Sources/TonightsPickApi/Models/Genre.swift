import Fluent
import struct Foundation.UUID

final class Genre: Model, @unchecked Sendable {
    static let schema = "genres"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "name")
    var name: String

    @Siblings(through: MovieGenre.self, from: \.$genre, to: \.$movie)
    var movies: [Movie]

    init() { }

    init(id: UUID? = nil, name: String) {
        self.id = id
        self.name = name
    }
}