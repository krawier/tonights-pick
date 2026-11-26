//
//  TasteView.swift
//  TonightsPick
//
//  Created by stud on 12/11/2026.
//

import SwiftUI

struct TasteView: View {

    @State private var viewModel: TasteViewModel

    init(store: MovieStore) {
        _viewModel = State(initialValue: TasteViewModel(store: store))
    }

    private let barColors: [Color] = [.appRed, .appYellow, .gray]
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 12), count: 3)

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Do you know your taste?")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color.appRed)
                        .padding(.leading, 8)

                    if viewModel.watched.isEmpty {
                        emptyState
                    } else {
                        genresCard
                        eraCard
                        watchedGrid
                    }
                }
                .padding()
            }
        }
    }

    // MARK: - Top genres

    private var genresCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Your top genres:")
                .font(.title.bold())

            ForEach(Array(viewModel.topGenres.enumerated()), id: \.element.id) { index, genre in
                HStack(spacing: 12) {
                    Capsule()
                        .fill(barColors[index % barColors.count])
                        .frame(width: barWidth(for: genre), height: 14)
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

    // MARK: - Era

    private var eraCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("You're a:")
                .font(.title3.bold())

            if let era = viewModel.topEra {
                HStack(spacing: 16) {
                    Image(systemName: eraSymbol(era))
                        .foregroundStyle(Color.appRed)
                    Text("\(era) kid")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color.appYellow)
                    Image(systemName: eraSymbol(era))
                        .foregroundStyle(Color.appRed)
                }
                .font(.title)
                .frame(maxWidth: .infinity)
            }
        }
        .foregroundStyle(.white)
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.appGrey, in: .rect(cornerRadius: 16))
    }

    private func eraSymbol(_ era: String) -> String {
        switch era {
        case "70s": "record.circle"
        case "80s": "radio"
        case "90s": "recordingtape"
        case "00s": "opticaldisc"
        case "10s": "iphone"
        case "20s": "tv"
        default: "film"
        }
    }

    // MARK: - Watched movies

    private var watchedGrid: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Movies watched:")
                .font(.title2.bold())
                .foregroundStyle(.white)

            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(viewModel.watched) { movie in
                    VStack(spacing: 6) {
                        Color.appGrey
                            .aspectRatio(2.0 / 3.0, contentMode: .fit)
                            .overlay {
                                Image(movie.poster)
                                    .resizable()
                                    .scaledToFill()
                            }
                            .clipShape(.rect(cornerRadius: 8))

                        Text(movie.title)
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .lineLimit(2)
                            .multilineTextAlignment(.center)
                    }
                }
            }
        }
    }

    // MARK: - Nothing watched yet

    private var emptyState: some View {
        VStack(spacing: 8) {
            Image(systemName: "popcorn")
                .font(.system(size: 48))
                .foregroundStyle(Color.appRed)
            Text("No movies watched yet")
                .font(.title3.bold())
                .foregroundStyle(.white)
            Text("Mark movies as watched to see your taste")
                .font(.subheadline.bold())
                .foregroundStyle(Color.appRed)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 80)
    }
}

#Preview {
    let store = MovieStore.preview
    store.markWatched("scream-1996")
    store.markWatched("leprechaun-1993")
    store.markWatched("rubber-2010")
    store.markWatched("the-room-2003")
    return TasteView(store: store)
}