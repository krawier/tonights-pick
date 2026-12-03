import SwiftUI

struct SwipeView: View {
    @State private var viewModel: SwipeViewModel
    @State private var offset: CGSize = .zero
    private let store: MovieStore

    init(store: MovieStore, pool: [Movie]) {
        self.store = store
        _viewModel = State(initialValue: SwipeViewModel(store: store, pool: pool))
    }
    
    var body: some View {
        if let pick = viewModel.pick{
            TonigthsPickView(movie: pick, source: .swipe, store: store)
        }else {
            
            ZStack {
                Color.appBackground.ignoresSafeArea()

                VStack(spacing: 20) {
                    // Top bar
                    HStack {
                        Text("Swipe It")
                            .font(.headline)
                            .foregroundStyle(Color.appRed)
                        Spacer()
                        Text(viewModel.progress)
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                    }

                    if let movie = viewModel.current {
                        card(poster: movie.poster, title: movie.title, meta: movie.meta)
                            .offset(offset)
                            .rotationEffect(.degrees(offset.width / 20))
                            .gesture(drag)

                        // Buttons
                        HStack(spacing: 32) {
                            actionButton("xmark", color: .red, size: 64) {
                                swipe(.nope, to: CGSize(width: -600, height: 0))
                            }
                            actionButton("star.fill", color: .cyan, size: 52) {
                                swipe(.star, to: CGSize(width: 0, height: -900))
                            }
                            actionButton("heart.fill", color: .green, size: 64) {
                                swipe(.like, to: CGSize(width: 600, height: 0))
                            }
                        }
                    } else {
                        // Round over – temporary until the Tonight's Pick screen exists
                        Spacer()
                        Text("Tonight's pick:")
                            .foregroundStyle(.gray)
                        Text(viewModel.pick?.title ?? "No movies match your filters")
                            .font(.title.bold())
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.center)
                        Spacer()
                    }
                }
                .padding()
            }
            
        }
        
    }

    // Drag the card with a finger; far enough = swipe, otherwise snap back
    private var drag: some Gesture {
        DragGesture()
            .onChanged { value in
                offset = value.translation
            }
            .onEnded { value in
                let x = value.translation.width
                let y = value.translation.height

                if x > 120 {
                    swipe(.like, to: CGSize(width: 600, height: 0))      // heart right
                } else if x < -120 {
                    swipe(.nope, to: CGSize(width: -600, height: 0))     // x left
                } else if y < -120 {
                    swipe(.star, to: CGSize(width: 0, height: -900))     // star up
                } else {
                    withAnimation(.spring) { offset = .zero }            // not far enough
                }
            }
    }

    // The movie card: poster + title at the bottom
    private func card(poster: String, title: String, meta: String) -> some View {
        Color.appGrey                                   // placeholder if the image is missing
            .aspectRatio(2.0 / 3.0, contentMode: .fit)
            .overlay {
                Image(poster)
                    .resizable()
                    .scaledToFill()
            }
            .overlay {
                // dark fade at the bottom so the white text stays readable
                LinearGradient(colors: [.clear, .black.opacity(0.8)],
                               startPoint: .center, endPoint: .bottom)
            }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.title.bold())
                    Text(meta)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.7))
                }
                .foregroundStyle(.white)
                .padding(20)
            }
            .clipShape(.rect(cornerRadius: 24))
            .contentShape(.rect(cornerRadius: 24))
    }

    // Round button with an SF Symbol
    private func actionButton(_ symbol: String, color: Color, size: CGFloat, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.system(size: size * 0.4, weight: .bold))
                .foregroundStyle(color)
                .frame(width: size, height: size)
                .background(Color.appGrey, in: .circle)
        }
    }

    // Fly the card away, then tell the ViewModel what happened
    private func swipe(_ action: SwipeAction, to target: CGSize) {
        withAnimation(.easeIn(duration: 0.25)) {
            offset = target
        } completion: {
            viewModel.handle(action)
            offset = .zero
        }
    }
}

#Preview {
    SwipeView(store: .preview, pool: MovieStore.preview.movies)
}
