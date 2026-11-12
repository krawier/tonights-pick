import Foundation
import Observation

/// Which group of chips on the Home screen
enum FilterCategory {
    case genre, era, streaming
}

@Observable
final class HomeViewModel {
    let genreOptions = ["Horror", "Comedy", "Drama", "Sci-Fi", "Fantasy", "Romance"]
    let eraOptions = ["70s", "80s", "90s", "00s", "10s", "20s"]
    let streamingOptions = ["Netflix", "Disney+", "Max", "Prime", "SkyShowtime"]

    private(set) var filter = MovieFilter()
    private let store: MovieStore

    init(store: MovieStore) {
        self.store = store
    }

    // MARK: - Chips

    func isSelected(_ option: String, in category: FilterCategory) -> Bool {
        switch category {
        case .genre: filter.genres.contains(option)
        case .era: filter.eras.contains(option)
        case .streaming: filter.streaming.contains(option)
        }
    }

    func toggle(_ option: String, in category: FilterCategory) {
        switch category {
        case .genre: filter.genres.toggle(option)
        case .era: filter.eras.toggle(option)
        case .streaming: filter.streaming.toggle(option)
        }
    }

    // MARK: - Results

    /// Movies that match the selected chips (the pool for Swipe It)
    var matchingMovies: [Movie] {
        store.movies.filter { filter.matches($0) }
    }

    /// For the "X movies match" label under the chips
    var matchingCount: Int {
        matchingMovies.count
    }
}

private extension Set {
    /// Adds the element if it's missing, removes it if it's there
    mutating func toggle(_ element: Element) {
        if contains(element) { remove(element) } else { insert(element) }
    }
}