import SwiftUI

struct HomeView: View {
    @State private var viewModel: HomeViewModel
    private let store: MovieStore
    
    init(store: MovieStore) {
        self.store = store
        _viewModel = State(initialValue: HomeViewModel(store: store))
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 16) {
                    // Title
                    Text("Tonight's Pick")
                        .font(.subheadline.bold())
                        .foregroundStyle(Color.appRed)
                    Text("What are we watching tonight?")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)

                    chipSection("Genre", options: viewModel.genreOptions, category: .genre)
                    chipSection("Era", options: viewModel.eraOptions, category: .era)
                    chipSection("Streaming", options: viewModel.streamingOptions, category: .streaming)

                    Text("\(viewModel.matchingCount) movies match")
                        .font(.footnote)
                        .foregroundStyle(.gray)

                    Spacer()

                    // Swipe It
                    NavigationLink {
                        SwipeView(store: store, pool: viewModel.matchingMovies)
                    } label: {
                        HStack {
                            Text("Swipe It!")
                                .font(.title3.bold())
                            Spacer()
                            Image(systemName: "movieclapper.fill")
                        }
                        .foregroundStyle(.white)
                        .padding()
                        .background(Color.appRed, in: .rect(cornerRadius: 16))
                    }

                    // Spin It
                    NavigationLink {
                        SpinView(store: store, pool: viewModel.matchingMovies)
                    } label: {
                        HStack {
                            Text("Spin It!")
                                .font(.title3.bold())
                            Spacer()
                            Image(systemName: "dice.fill")
                        }
                        .foregroundStyle(.white)
                        .padding()
                        .background(Color.appRed, in: .rect(cornerRadius: 16))
                    }
                }
                .padding()
            }
        }
    }

    // One category: title + grid of chips
    private func chipSection(_ title: String, options: [String], category: FilterCategory) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 8) {
                ForEach(options, id: \.self) { option in
                    chip(option, category: category)
                }
            }
        }
    }

    // One chip: asks the ViewModel if it's selected and tells it when tapped
    private func chip(_ option: String, category: FilterCategory) -> some View {
        let isOn = viewModel.isSelected(option, in: category)
        return Button {
            withAnimation(.easeInOut(duration: 0.15)) {
                viewModel.toggle(option, in: category)
            }
        } label: {
            Text(option)
                .font(.footnote.bold())
                .foregroundStyle(.white)
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity)
                .background(isOn ? Color.appRed : Color.appGrey, in: .capsule)
        }
    }
}

#Preview {
    HomeView(store: .preview)
}