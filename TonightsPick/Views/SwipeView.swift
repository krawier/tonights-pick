import SwiftUI

struct SwipeView: View {
    // Mock data – later this comes from SwipeViewModel
    private let mockMovies = [
        ("Movie title 1", "1996 · Horror"),
        ("Movie title 2", "2010 · Comedy"),
        ("Movie title 3", "1985 · Sci-Fi"),
    ]

    @State private var index = 0
    @State private var offset: CGSize = .zero

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            VStack(spacing: 20) {
                // Top bar
                HStack {
                    Text("Swipe It")
                        .font(.headline)
                        .foregroundStyle(Color.appRed)
                    Spacer()
                    Text("\(min(index + 1, mockMovies.count)) / \(mockMovies.count)")
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                }

                if index < mockMovies.count {
                    card(title: mockMovies[index].0, meta: mockMovies[index].1)
                        .offset(offset)
                        .rotationEffect(.degrees(offset.width / 20))
                        .gesture(drag)

                    // Buttons
                    HStack(spacing: 32) {
                        actionButton("xmark", color: .red, size: 64) {
                            swipe(to: CGSize(width: -600, height: 0))
                        }
                        actionButton("star.fill", color: .cyan, size: 52) {
                            swipe(to: CGSize(width: 0, height: -900))
                        }
                        actionButton("heart.fill", color: .green, size: 64) {
                            swipe(to: CGSize(width: 600, height: 0))
                        }
                    }
                } else {
                    Spacer()
                    Text("No more cards")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                    Button("Start over") { index = 0 }
                        .foregroundStyle(Color.appRed)
                    Spacer()
                }
            }
            .padding()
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
                    swipe(to: CGSize(width: 600, height: 0))      // ♥ right
                } else if x < -120 {
                    swipe(to: CGSize(width: -600, height: 0))     // ✕ left
                } else if y < -120 {
                    swipe(to: CGSize(width: 0, height: -900))     // ★ up
                } else {
                    withAnimation(.spring) { offset = .zero }     // not far enough
                }
            }
    }

    // The movie card (placeholder poster for now)
    private func card(title: String, meta: String) -> some View {
        RoundedRectangle(cornerRadius: 24)
            .fill(Color.appGrey)
            .overlay {
                Image(systemName: "film")
                    .font(.system(size: 80))
                    .foregroundStyle(.white.opacity(0.3))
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
            .aspectRatio(2.0 / 3.0, contentMode: .fit)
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

    // Fly the card away, then show the next one
    private func swipe(to target: CGSize) {
        withAnimation(.easeIn(duration: 0.25)) {
            offset = target
        } completion: {
            index += 1
            offset = .zero
        }
    }
}

#Preview {
    SwipeView()
}