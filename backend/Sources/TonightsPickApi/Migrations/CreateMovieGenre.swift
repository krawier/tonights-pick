import Fluent

struct CreateMovieGenre: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema("movie_genres")
            .id()
            .field("movie_id", .uuid, .required, .references("movies", "id", onDelete: .cascade))
            .field("genre_id", .uuid, .required, .references("genres", "id", onDelete: .cascade))
            .unique(on: "movie_id", "genre_id")
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema("movie_genres").delete()
    }
}