//
//  TonightsPickViewModel.swift
//  TonightsPick
//
//  Created by stud on 03/12/2026.
//

import Foundation
import Observation

@Observable
final class TonightsPickViewModel {
    
    let movie: Movie
    let source: PickSource
    private let store: MovieStore
    
    init(movie: Movie, source: PickSource, store: MovieStore) {
        self.movie = movie
        self.source = source
        self.store = store
    }
    
    var showHeadline: Bool{
        source != .watchlist
    }
    
    var playsRevealSound: Bool {
    source == .swipe
    }
    
    var isWatched: Bool{
        store.status(of: movie.id) == .watched
    }
    
    func markWatched(){
        store.markWatched(movie.id)
    }
    
    func removeFromWatchlist() {
        store.remove(movie.id)
    }
    
}
