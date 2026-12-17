import SwiftUI

struct SpinView: View {
    @State private var viewModel: SpinViewModel
    private let store: MovieStore
    private let colors: [Color] = [.appRed, .appGrey, .appYellow]

    init(store: MovieStore, pool: [Movie]) {
        self.store = store
        _viewModel = State(initialValue: SpinViewModel(pool: pool))
    }

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            VStack(spacing: 24) {
                Text("Spin It")
                    .font(.headline)
                    .foregroundStyle(Color.appRed)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()

                if viewModel.movies.isEmpty {
                    Text("No movies match your filters")
                        .font(.title.bold())
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                } else {
                    wheel
                    result
                }

                Spacer()

                if !viewModel.movies.isEmpty {
                    spinButton
                }
            }
            .padding()
        }
    }

    // The wheel: one slice + title per movie, rotated by the ViewModel
    private var wheel: some View {
        ZStack {
            ForEach(Array(viewModel.movies.enumerated()), id: \.element.id) { index, movie in
                let start = Double(index) * viewModel.sliceAngle

                WheelSlice(start: start, end: start + viewModel.sliceAngle)
                    .fill(colors[index % colors.count])

                Text(movie.title)
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .frame(width: 110)
                    .offset(x: 75)   // move out from the center...
                    .rotationEffect(.degrees(start + viewModel.sliceAngle / 2 - 90))   // ...into the middle of its slice
            }
        }
        .frame(width: 320, height: 320)
        .overlay { Circle().stroke(.white, lineWidth: 4) }
        .rotationEffect(.degrees(viewModel.rotation))
        .overlay(alignment: .top) {
            // pointer (outside the rotation, so it stays still)
            Image(systemName: "arrowtriangle.down.fill")
                .font(.largeTitle)
                .foregroundStyle(.white)
                .offset(y: -24)
        }
    }

    // Winner + link to details, shown after the wheel stops
    @ViewBuilder
    private var result: some View {
        if let pick = viewModel.pick {
            VStack(spacing: 8) {
                Text(pick.title)
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                NavigationLink("See details") {
                    TonightsPickView(movie: pick, source: .wheel, store: store)
                }
                .foregroundStyle(Color.appRed)
            }
            .transition(.scale.combined(with: .opacity))
        }
    }

    private var spinButton: some View {
        Button {
            SoundService.shared.play("spin.wav")
            // ease-out over 4 s: fast start, slow stop (same curve as the sound)
            withAnimation(.timingCurve(0.33, 1, 0.68, 1, duration: 4)) {
                viewModel.spin()
            } completion: {
                withAnimation { viewModel.finish() }
            }
        } label: {
            Text(viewModel.isSpinning ? "Spinning..." : "Spin!")
                .font(.title3.bold())
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.appRed, in: .rect(cornerRadius: 16))
        }
        .disabled(viewModel.isSpinning)
    }
}

// One piece of the wheel, angles in degrees clockwise from the top
struct WheelSlice: Shape {
    let start: Double
    let end: Double

    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        var path = Path()
        path.move(to: center)
        path.addArc(center: center, radius: min(rect.width, rect.height) / 2,
                    startAngle: .degrees(start - 90), endAngle: .degrees(end - 90),
                    clockwise: false)
        path.closeSubpath()
        return path
    }
}

#Preview {
    NavigationStack {
        SpinView(store: .preview, pool: MovieStore.preview.movies)
    }
}