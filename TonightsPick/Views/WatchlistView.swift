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
        MockMovie(id: "2", poster: "leprechaun", title: "Leprechaun", meta: "1993 ; Horror" ),
        MockMovie(id: "3", poster: "rubber", title: "Rubber", meta: "2010 ; Horror, Comedy" ),
        MockMovie(id: "4", poster: "Sharknado", title: "Sharknado", meta: "2013 ; Sci-Fi" ),
        MockMovie(id: "5", poster: "the_room", title: "The Room", meta: "2003 ; Drama" ),
        
        
        
    ]
    
    var body: some View{
        ZStack{
            Color.appBackground.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Watchlist")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color.appRed)
                    .padding(.leading, 8)
                
                Text("\(movies.count) movies to watch")
                    .font(.subheadline.bold())
                    .foregroundStyle(.gray)
                    .padding(.leading, 8)
                
                
                
                if movies.isEmpty {
                    Spacer()
                    Text("Your watchlist is empty!")
                        .font(.title3.bold())
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                }else{
                    ScrollView{
                        VStack(spacing: 12){
                            ForEach(movies){movie in
                                row(movie)
                                    .transition(.move(edge: .trailing).combined(with: .opacity))
                                
                            }
                            
                        }
                    }
                }
                
            }
            .padding()
        }
    }

    
    private func row(_ movie: MockMovie) -> some View {
        HStack(spacing: 16) {
            // Small poster
            Color.appGrey
                .frame(width: 60, height: 90)
                .overlay {
                    Image(movie.poster)
                        .resizable()
                        .scaledToFill()
                }
                .clipShape(.rect(cornerRadius: 8))

            // Title and info
            VStack(alignment: .leading, spacing: 4) {
                Text(movie.title)
                    .font(.headline.bold())
                    .foregroundStyle(.white)
                Text(movie.meta)
                    .font(.subheadline)
                    .foregroundStyle(.gray)
            }

            Spacer()

            // Mark as watched
            Button {
                print("watched: \(movie.title)")
                remove(movie)
            } label: {
                Image(systemName: "eye.fill")
                    .font(.title3)
                    .foregroundStyle(.white)
            }

            // Remove from watchlist
            Button {
                print("removed: \(movie.title)")
                remove(movie)
            } label: {
                Image(systemName: "minus.circle.fill")
                    .font(.title3)
                    .foregroundStyle(Color.appRed)
            }
        }
        .padding(12)
        .background(Color.appGrey.opacity(0.5), in: .rect(cornerRadius: 16))
    }

    private func remove(_ movie: MockMovie) {
        withAnimation {
            movies.removeAll { $0.id == movie.id }
        }
    }

}  

#Preview {
    WatchlistView()
}