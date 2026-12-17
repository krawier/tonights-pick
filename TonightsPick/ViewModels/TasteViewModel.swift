//
//  TasteViewModel.swift
//  TonightsPick
//
//  Created by stud on 26/11/2026.
//

import Foundation
import Observation


/// one of the bars
struct GenreStat: Identifiable{
    let name: String
    let count: Int
    var id: String {name}
}

@Observable
final class TasteViewModel{
    private let store: MovieStore
    
    init(store: MovieStore){
        self.store = store
    }
    
    var watched: [Movie]{
        store.watched
    }
    
    /// top 3
    var topGenres: [GenreStat]{
        
        var counts: [String: Int] = [:]
        for movie in watched{
            for genre in movie.genres {
                counts[genre, default: 0]+=1
            }
        }
        return counts
            .map {GenreStat(name: $0.key, count: $0.value)}
            .sorted {$0.count > $1.count || ($0.count == $1.count && $0.name < $1.name)}
            .prefix(3)
            .map{$0}
        
        
    }
    
    var topEra: String? {
        
        var counts: [String: Int] = [:]
        for movie in watched{
            counts[movie.era, default: 0]+=1
        }
        return counts.max {$0.value < $1.value}?.key
        
    }
    
    var maxGenreCount: Int {
        topGenres.first?.count ?? 1
    }
    
    
}
