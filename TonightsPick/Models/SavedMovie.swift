import Foundation

struct SavedMovie: Identifiable, Codable {
    let movieId: String
    var status: WatchStatus
    var updatedAt: Date

    var id: String { movieId }
}