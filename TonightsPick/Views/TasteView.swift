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
    
    var body: some View{
        ZStack{
            Color.appBackground.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 16) {
                
                Text("Taste")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Color.appRed)
                    .padding(.leading, 8)
                
                
                
            }
            .padding()
        }
    }
    
}
//private func row(_ movie: MockMovie)-> some View{
//    HStack(spacing: 16){
//        
//        Color.appGrey
//            .frame(width: 60, height: 90)
//            .overlay{
//                Image(movie.poster)
//                    .resizable()
//                    .scaledToFit()
//            }
//            .clipShape(.rect(cornerRadius: 8))
//        
//        VStack(alignment: .leading, spacing: 4){
//            Text(movie.title)
//                .font(.headline.bold())
//                .foregroundStyle(.white)
//            Text(movie.meta)
//                .font(.subheadline)
//                .foregroundStyle(.gray)
//            
//            Spacer()
//            
//            Button{
//                
//                
//                print("watched: \(movie.title)")
//                remove(movie)
//                
//            }
//            
//            
//        }
//        
//    }
//}
//
//
//
//private func remove(_ movie: MockMovie){
//    
//    withAnimation{
//        movies.removeAll { $0.id == movie.id}
//    }
//    
//}




#Preview {
    TasteView()
}
