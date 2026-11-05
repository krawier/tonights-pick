//
//  MainTabView.swift
//  TonightsPick
//
//  Created by stud on 05/11/2026.
//

import SwiftUI
struct MainTabView: View {
    var body: some View{
        
        TabView{
            
            Tab("Home", systemImage: "house.fill"){
                HomeView()
            }
            Tab("Taste", systemImage: "popcorn.fill"){
                //TasteView() TODO
                Text("Taste - coming soon")
            }
            Tab("Watchlist", systemImage: "film.stack"){
                //WatchlistView() TODO
                Text("Watchlist - coming soon")
            }
            
        }
        .tint(Color.appRed)
        .preferredColorScheme(.dark)
        
        
    }
    
    
}

#Preview{
    MainTabView()
}
