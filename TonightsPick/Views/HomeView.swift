//
//  HomeView.swift
//  TonightsPick
//
//  Created by stud on 05/11/2026.
//
import SwiftUI
struct HomeView: View{
    
    private let genre_options = ["Horror", "Comedy", "Drama", "Sc-Fi", "Fantasy", "Romance"]
    private let era_options = ["70s", "80s", "90s", "00s", "10s", "20s"]
    private let streaming_options = ["Netflix", "Disney+", "Max", "Prime", "SkyShowtime"]
    
    @State private var selected: Set<String> = []
    
    var body: some View{
        
        ZStack{
            
            Color.appBackground.ignoresSafeArea();
            
            VStack(alignment: .leading, spacing: 16){
                //Title up left
                Text("Tonight's Pick")
                    .font(.subheadline.bold())
                    .foregroundStyle(Color.appRed)
                Text("What are we watching tonight?")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                
                //Genre
                Text("Genre")
                    .font(.headline)
                    .foregroundStyle(.white)
                
                LazyVGrid(columns: [GridItem(.adaptive(minimum:100))], spacing: 8){
                    ForEach(genre_options, id: \.self){genre in
                        chip(genre)
                    }
                }
                //Era
                Text("Era")
                    .font(.headline)
                    .foregroundStyle(.white)
                
                LazyVGrid(columns: [GridItem(.adaptive(minimum:100))], spacing: 8){
                    ForEach(era_options, id: \.self){era in
                        chip(era)
                    }
                }
                //Streaming
                Text("Streaming")
                    .font(.headline)
                    .foregroundStyle(.white)
                
                LazyVGrid(columns: [GridItem(.adaptive(minimum:100))], spacing: 8){
                    ForEach(streaming_options, id: \.self){stream in
                        chip(stream)
                    }
                }
                
                Spacer()
                //SwipeIt!
                Button{
                    print("\(selected)")
                } label: {
                    HStack{
                        Text("SwipeIt!")
                            .font(.title3.bold())
                            
                        Spacer()
                        Image(systemName: "movieclapper.fill" )
                    }
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.appRed, in: .rect(cornerRadius: 16))
                }
                
               
                //SpinIt!
                Button{
                    print("watchlist")
                } label: {
                    HStack{
                        Text("SpinIt!")
                            .font(.title3.bold())
                            
                        Spacer()
                        Image(systemName: "dice.fill" )
                    }
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.appRed, in: .rect(cornerRadius: 16))
                }
                
                
                
            }
            .padding()
        }
        
    }
    
    private func chip(_ option: String)-> some View{
        let isOn = selected.contains(option)
        return Button {
            withAnimation(.easeInOut(duration: 0.15)){
                if isOn {selected.remove(option)} else {selected.insert(option)}
            }
        }label: {
            Text(option)
                .font(.footnote.bold())
                .foregroundStyle(.white)
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity)
                .background(isOn ? Color.appRed : Color.appGrey, in: .capsule)
        }
    }
    
}

#Preview{
    HomeView()
}
