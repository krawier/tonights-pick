import Fluent

struct CreateMovie: AsyncMigration {
    func prepare(on database: any Database) async throws {
        try await database.schema("movies")
            .id()
            .field("title", .string, .required)
            .field("release_date", .date, .required)
            .field("poster", .string)
            .field("trailer", .string)
            .create()
    }

    func revert(on database: any Database) async throws {
        try await database.schema("movies").delete()
    }
}