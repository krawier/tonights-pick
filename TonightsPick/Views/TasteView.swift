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

struct TasteView: View {
    
    //some mock data i will need TasteViewModel (store.taste?)
    @State private var movies = [
        
        MockMovie(id: "1", poster: "scream", title: "Scream", meta: "1996 ; Horror" ),
        MockMovie(id: "2", poster: "leprechaun", title: "Leprechaun", meta: "1993 ; Horror" ),
        MockMovie(id: "3", poster: "rubber", title: "Rubber", meta: "2010 ; Horror, Comedy" ),
        MockMovie(id: "4", poster: "Sharknado", title: "Sharknado", meta: "2013 ; Sci-Fi" ),
        MockMovie(id: "5", poster: "the_room", title: "The Room", meta: "2003 ; Drama" ),
        
        
        
    ]
    
    init(store: MovieStore){
        _viewModel = State(initialValue: TasteViewModel(store: store))
    }
    
    var body: some View{
        ZStack{
            Color.appBackground.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Do you know your taste?")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color.appRed)
                    .padding(.leading, 8)
                
                
                    
                    
                                        
                VStack(){
                    
                    Text("Your top genres:")
                        .font(.title3.bold())
                    

                }
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.appGrey, in: .rect(cornerRadius: 16))
                
                
                
                VStack(){
                    
                    Text("You're a:")
                        .font(.title3.bold())
                    
                    HStack(){
                        
                        Image(systemName: "recordingtape")
                            .foregroundStyle(Color.appRed)
                        Text("90s kid")
                            .font(.title.bold())
                            .foregroundStyle(Color.appYellow)
                        Image(systemName: "recordingtape")
                            .foregroundStyle(Color.appRed)
                    }
                    

                }
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.appGrey, in: .rect(cornerRadius: 16))
                
                
                
                Text("Movies watched: ")
                    .font(.title.bold())
                    .foregroundStyle(.white)
            }
            .padding()
        }
    }
    
}




#Preview {
    TasteView()
}
