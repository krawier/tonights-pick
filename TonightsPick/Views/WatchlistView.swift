//
//  WatchlistView.swift
//  TonightsPick
//
//  Created by stud on 12/11/2026.
//

import SwiftUI

private struct MockMovie: Identifiable {
    
    let id: String
    let poster: String
    let title: String
    let meta: String
    
}

struct WatchlistView: View {
    
    //some mock data i will need WatchlistViewmodel (store.watchlist?)
    @State private var movies = [
        
        MockMovie(id: "1", poster: "scream", title: "Scream", meta: "1996 ; Horror" ),
        MockMovie(id: "2", poster: "leprachaun", title: "Leprachaun", meta: "1993 ; Horror" ),
        MockMovie(id: "3", poster: "rubber", title: "Rubber", meta: "2010 ; Horror, Comedy" ),
        MockMovie(id: "4", poster: "Sharknado", title: "Sharknado", meta: "2013 ; Sci-Fi" ),
        MockMovie(id: "5", poster: "the_room", title: "The Room", meta: "2003 ; Drama" ),
        
        
        
    ]
    
    var body: some View{
        ZStack{
            Color.appBackground.ignoresSafeArea()
            
        }
    }

    
    
}
