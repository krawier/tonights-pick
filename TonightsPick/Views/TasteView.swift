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
    
    @State private var viewModel: TasteViewModel
    
    init(store: MovieStore){
        _viewModel = State(initialValue: TasteViewModel(store: store))
    }
    
    private let barColors: [Color] = [.appRed, .appYellow, .appGrey]
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)
    
    var body: some View{
        ZStack{
            Color.appBackground.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 16) {
                
                
                ScrollView{
                    
                    Text("Do you know your taste?")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color.appRed)
                        .padding(.leading, 8)
                    if viewModel.watched.isEmpty {
                        emptyState
                    }else {
                        genresCard
                        eraCard
                        watchedGrid
                    }
                    
                    
                }
                .padding()
                
                
            }
        }
    }
    
    private var genresCard: some View{
        
        VStack(alignment: .leading, spacing: 16){
            
            Text("Your top genres:")
                .font(.title.bold())
            
            ForEach(Array(viewModel.topGenres.enumerated()), id: \.element.id){index, genre in
                HStack(spacing: 12){
                    Capsule()
                        .fill(barColors[index % barColors.count])
                        .frame(width: barWidth(for: genre), height: 14 )
                    Text(genre.name)
                        .font(index == 0 ? .headline : .subheadline)
                }
            }
            
        }
        .foregroundStyle(.white)
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.appGrey, in: .rect(cornerRadius: 16))
        
    }
    
    private func barWidth(for genre: GenreStat) -> CGFloat {
        
        let ratio = CGFloat(genre.count) / CGFloat(viewModel.maxGenreCount)
        return max(24, 180 * ratio)
    }
    
    
    private var eraCard: some View{
        
    }
    
    private var watchedGrid: some View{
        
    }
    
    private var emptyState: some View{
        
    }





#Preview {
    TasteView()
}
