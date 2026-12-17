import SwiftUI

struct WatchlistView: View {
    @State private var viewModel: WatchlistViewModel
    private let store: MovieStore

    init(store: MovieStore) {
        self.store = store
        _viewModel = State(initialValue: WatchlistViewModel(store: store))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 16) {
                    Text("Watchlist")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color.appRed)
                        .padding(.leading, 8)

                    Text("\(viewModel.movies.count) movies to watch")
                        .font(.subheadline.bold())
                        .foregroundStyle(.gray)
                        .padding(.leading, 8)

                    if viewModel.movies.isEmpty {
                        Spacer()
                        Text("Your watchlist is empty!")
                            .font(.title3.bold())
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                        Spacer()
                    } else {
                        ScrollView {
                            VStack(spacing: 12) {
                                ForEach(viewModel.movies) { movie in
                                    NavigationLink {
                                        TonightsPickView(movie: movie, source: .watchlist, store: store)
                                    } label: {
                                        row(movie)
                                    }
                                    .transition(.move(edge: .trailing).combined(with: .opacity))
                                }
                            }
                        }
                    }
                }
                .padding()
            }
        }
    }

    private func row(_ movie: Movie) -> some View {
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
                withAnimation { viewModel.markWatched(movie) }
            } label: {
                Image(systemName: "eye.fill")
                    .font(.title3)
                    .foregroundStyle(.white)
            }

            // Remove from watchlist
            Button {
                withAnimation { viewModel.remove(movie) }
            } label: {
                Image(systemName: "minus.circle.fill")
                    .font(.title3)
                    .foregroundStyle(Color.appRed)
            }
        }
        .padding(12)
        .background(Color.appGrey.opacity(0.5), in: .rect(cornerRadius: 16))
        .contentShape(.rect)
    }
}

#Preview {
    WatchlistView(store: .preview)
}