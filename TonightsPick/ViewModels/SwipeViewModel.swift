import Foundation
import Observation

@Observable
final class SwipeViewModel {

    static let deckSize = 20

    private let store: MovieStore
    private(set) var deck: [Movie]
    private(set) var index = 0
    private(set) var liked: [Movie] = []
    private(set) var pick: Movie?
    
    // these match the filters
    init(store: MovieStore, pool: [Movie]) {
        self.store = store
        self.deck = Array(pool.shuffled().prefix(Self.deckSize))
    }

    // card on top or nil when round is over
    var current: Movie? {
        pick == nil && index < deck.count ? deck[index] : nil
    }

    var progress: String{
        "\(min(index + 1, deck.count)) / \(deck.count)"
    }

    func handle(_ action: SwipeAction){

        guard let movie =  current else { return }

        switch  action {
        case .nope:
            break
        case .like:
            liked.append(movie)
            store.addToWatchlist(movie.id)
        case .star:
            store.addToWatchlist(movie.id)
            pick = movie 
            return
        }

        index += 1
        if index >= deck.count {
            // if theres no star pick at random
            pick = liked.randomElement() ?? deck.randomElement()
        }

    }


}