//
//  TonightsPickView.swift
//  TonightsPick
//
//  Created by stud on 03/12/2026.
//


import SwiftUI
import AVKit
import WebKit

struct TonightsPickView: View{
    
    @State private var viewModel: TonightsPickViewModel
    @State private var player: AVPlayer?
    @Environment(\.dismiss) private var dismiss
    
    init(movie: Movie, source: PickSource, store: MovieStore){
        _viewModel = State(initialValue:TonightsPickViewModel(movie: movie, source: source, store: store))
    }
    
    var body: some View {
        let movie = viewModel.movie
        
        ZStack{
            
            Color.appBackground.ignoresSafeArea()
            
            ScrollView{
                VStack(alignment: .leading, spacing: 16){
                    if viewModel.showHeadline{
                        Text("Tonight's pick")
                            .font(.headline)
                            .foregroundStyle(Color.appRed)
                    }
                    
                    media
                    
                    Text(movie.title)
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)
                    Text(movie.meta)
                        .foregroundStyle(.gray)
                    Text("Watch on: \(movie.streaming.joined(separator: ", "))")
                    
                    buttons
                    
                }
                .padding()
            }
            
        }
        .onAppear {
            setUpTrailer()
            if viewModel.playsRevealSound {
                SoundService.shared.play("reveal.mp3")
            }
        }
        .onDisappear{ player?.pause() }
    }
    
    
    @ViewBuilder
    private var media: some View {
        if let player {
            // local file from Resources (AVKit)
            VideoPlayer(player: player)
                .aspectRatio(16.0 / 9.0, contentMode: .fit)
                .clipShape(.rect(cornerRadius: 16))
        } else if let key = viewModel.movie.youtube,
                let url = URL(string: "https://www.youtube.com/embed/\(key)?playsinline=1") {
            // YouTube trailer embedded in the app
            WebView(url: url)
                .aspectRatio(16.0 / 9.0, contentMode: .fit)
                .clipShape(.rect(cornerRadius: 16))
        } else {
            Color.appGrey
                .aspectRatio(2.0 / 3.0, contentMode: .fit)
                .overlay {
                    Image(viewModel.movie.poster)
                        .resizable()
                        .scaledToFill()
                }
                .clipShape(.rect(cornerRadius: 16))
                .frame(maxWidth: 240)
                .frame(maxWidth: .infinity)
        }
    }
    
    private func setUpTrailer() {
        guard player == nil,
            let name = viewModel.movie.trailer,
            let url = Bundle.main.url(forResource: name, withExtension: "mp4") else {return}
        player = AVPlayer(url:url)
    }
    
    private var buttons: some View {
        
        VStack(spacing: 12){
            
            Button{
                withAnimation{ viewModel.markWatched()}
            } label: {
                
                Label(viewModel.isWatched ? "Watched" : "Mark as watched",
                      systemImage: viewModel.isWatched ? "checkmark.circle.fill" : "eye.fill")
                .font(.title3.bold())
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.appRed, in: .rect(cornerRadius: 16))
                
            }
            .disabled(viewModel.isWatched)
            
            
            Button{
                if viewModel.source == .watchlist {
                    viewModel.removeFromWatchlist()
                }
                dismiss()
            }label: {
                
                Text(viewModel.source == .watchlist ? "Remove from watchlist" : "Pick another")
                .font(.title3.bold())
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.appRed, in: .rect(cornerRadius: 16))
                
                
            }
        }
        .padding(.top, 8)
        
    }
    
}

