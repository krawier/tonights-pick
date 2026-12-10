import Foundation

struct Movie: Identifiable, Codable {
    let id: String
    let title: String
    let year: Int
    let genres: [String]
    let streaming: [String]
    let poster: String
    let trailer: String?
    let youtube: String?

    var era: String {
        let decade = (year / 10 * 10) % 100
        return decade == 0 ? "00s" : "\(decade)s"
    }

    var meta: String {
    "\(year) · \(genres.joined(separator: ", "))"
    }
}