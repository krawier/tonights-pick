import Foundation
import Observation

@Observable
final class MovieStore {
    private(set) var movies: [Movie] = []
    private(set) var saved: [SavedMovie] = []

    private let saveURL: URL

    init(moviesURL: URL, saveURL: URL) throws {
        self.saveURL = saveURL
        let data = try Data(contentsOf: moviesURL)
        movies = try JSONDecoder().decode([Movie].self, from: data)
        loadSaved()
    }

    // MARK: - Lists for screens

    /// watchlist screen and the wheel (Spin It)
    var watchlist: [Movie] {
        savedMovies(with: .toWatch)
    }

    /// taste screen, most recently watched first
    var watched: [Movie] {
        savedMovies(with: .watched)
    }

    func movie(id: String) -> Movie? {
        movies.first { $0.id == id }
    }

    func status(of movieId: String) -> WatchStatus? {
        saved.first { $0.movieId == movieId }?.status
    }

    // MARK: - Changes

    /// heart in Swipe. Does nothing if the movie is already saved (one entry per movie).
    func addToWatchlist(_ movieId: String) {
        guard status(of: movieId) == nil else { return }
        saved.append(SavedMovie(movieId: movieId, status: .toWatch, updatedAt: Date()))
        persist()
    }

    /// "Mark as watched". Also works for a movie that is not on the watchlist.
    func markWatched(_ movieId: String) {
        if let index = saved.firstIndex(where: { $0.movieId == movieId }) {
            saved[index].status = .watched
            saved[index].updatedAt = Date()
        } else {
            saved.append(SavedMovie(movieId: movieId, status: .watched, updatedAt: Date()))
        }
        persist()
    }

    /// Remove button on the Watchlist screen
    func remove(_ movieId: String) {
        saved.removeAll { $0.movieId == movieId }
        persist()
    }

    // MARK: - Private

    private func savedMovies(with status: WatchStatus) -> [Movie] {
        saved
            .filter { $0.status == status }
            .sorted { $0.updatedAt > $1.updatedAt }
            .compactMap { movie(id: $0.movieId) }
    }

    private func loadSaved() {
        guard let data = try? Data(contentsOf: saveURL) else { return }
        saved = (try? JSONDecoder().decode([SavedMovie].self, from: data)) ?? []
    }

    private func persist() {
        do {
            let data = try JSONEncoder().encode(saved)
            try data.write(to: saveURL, options: .atomic)
        } catch {
            print("Failed to save: \(error)")
        }
    }
}