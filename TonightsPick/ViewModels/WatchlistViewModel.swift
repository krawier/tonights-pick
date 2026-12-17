import Foundation
import Observation

@Observable
final class WatchlistViewModel {

    private let store: MovieStore

    init(store: MovieStore){
        self.store = store
    }

    var movies: [Movie] {
        store.watchlist
    }

    func markWatched(_ movie: Movie) {
        store.markWatched(movie.id)
    }

    func remove(_ movie: Movie) {
        store.remove(movie.id)
    }


}