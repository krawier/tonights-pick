//
//  SpinViewModel.swift
//  TonightsPick
//
//  Created by stud on 10/12/2026.
//

import Foundation
import Observation

@Observable
final class SpinViewModel {
    
    static let wheelSize = 8
    
    let movies: [Movie]
    private(set) var rotation: Double = 0 //degrees, clockwise
    private(set) var isSpinning = false
    private(set) var pick: Movie?
    private var selected = 0
    
    init(pool: [Movie]){
        movies = Array(pool.shuffled().prefix(Self.wheelSize))
    }
    
    var sliceAngle: Double(
        360 / Double(max(movies.count, 1))
    )
    
    func spin(){
        
        guard !isSpinning, !movies.isEmpty else {return}
        isSpinning = true
        pick = nil
        selected = Int.random(in: movies.indices)
        
        let center = (Double(selected) + 0.5 ) * sliceAngle
        let current = rotation.truncatingRemainder(dividingBy: 360)
        var offset = (center - center).truncatingRemainder(dividingBy: 360)
        if offset < 0 {offset += 360}
        rotation += 5 * 360 + offset
        
        
    }
    
    func finish() {
        isSpinning = false
        pick = movies[selected]
    }
    
}
