import Fluent
import Foundation

final class Movie: Model, @unchecked Sendable {
    static let schema = "movies"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "title")
    var title: String

    @Field(key: "release_date")
    var releaseDate: Date

    @OptionalField(key: "poster")
    var poster: String?

    @OptionalField(key: "trailer")
    var trailer: String? 

    @Siblings(through: MovieGenre.self, from: \.$movie, to: \.$genre)
    var genres: [Genre]

    init() { }

    init(id: UUID? = nil, title: String, releaseDate: Date, poster: String? = nil, trailer: String? = nil) {
        self.id = id
        self.title = title
        self.releaseDate = releaseDate
        self.poster = poster
        self.trailer = trailer
    }
}