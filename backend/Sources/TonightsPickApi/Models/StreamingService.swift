import Fluent
import struct Foundation.UUID

final class StreamingService: Model, @unchecked Sendable {
    static let schema = "streamings"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "name")
    var name: String 

    @Siblings(through: MovieStreaming.self, from: \.$streaming, to: \.$movie)
    var movies: [Movie]

    init() { }

    init(id: UUID? = nil, name: String) {
        self.id = id
        self.name = name
    }
}