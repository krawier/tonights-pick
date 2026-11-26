//
//  MainTabView.swift
//  TonightsPick
//
//  Created by stud on 05/11/2026.
//

import SwiftUI
struct MainTabView: View {

    let store: MovieStore

    var body: some View{
        
        TabView{
            
            Tab("Home", systemImage: "house.fill"){
                HomeView(store: store)
            }
            Tab("Taste", systemImage: "popcorn.fill"){
                TasteView(store: store)
            }
            Tab("Watchlist", systemImage: "film.stack"){
                WatchlistView(store: store)
            }
            
        }
        .tint(Color.appRed)
        .preferredColorScheme(.dark)
        
        
    }
    
    
}

#Preview{
    MainTabView(store: .preview)
}
