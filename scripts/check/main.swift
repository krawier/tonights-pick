import Foundation

// paths are relative to the repo root (run via scripts/check.sh)
let moviesURL = URL(fileURLWithPath: "TonightsPick/Resources/movies.json")
let saveURL = FileManager.default.temporaryDirectory.appendingPathComponent("tonights-pick-check.json")
try? FileManager.default.removeItem(at: saveURL)   // clean start

// 1. Models and filter
let store = try MovieStore(moviesURL: moviesURL, saveURL: saveURL)
print("Loaded \(store.movies.count) movies")

var filter = MovieFilter()
filter.genres = ["Horror"]
filter.eras = ["90s"]
filter.streaming = ["Netflix"]
print("90s horror:", store.movies.filter { filter.matches($0) }.map(\.title))

// 2. Watchlist and saving
store.addToWatchlist("scream-1996")
store.addToWatchlist("rubber-2010")
store.addToWatchlist("scream-1996")   // duplicate, should be ignored
store.markWatched("rubber-2010")
print("Watchlist:", store.watchlist.map(\.title))
print("Watched:", store.watched.map(\.title))

// did the data survive?
let reloaded = try MovieStore(moviesURL: moviesURL, saveURL: saveURL)
print("After reload:", reloaded.watchlist.map(\.title), reloaded.watched.map(\.title))

// 3. HomeViewModel
let home = HomeViewModel(store: store)
home.toggle("Horror", in: .genre)
home.toggle("90s", in: .era)
print("Home matches:", home.matchingCount, home.matchingMovies.map(\.title))

home.toggle("90s", in: .era)   // deselect the era chip
print("After deselecting 90s:", home.matchingCount)

// 4. SwipeViewModel
let swipe = SwipeViewModel(store: store, pool: home.matchingMovies)
print("Deck size:", swipe.deck.count)
swipe.handle(.like)
swipe.handle(.nope)
swipe.handle(.star)
print("Pick:", swipe.pick?.title ?? "none")
print("Watchlist now:", store.watchlist.map(\.title))

// 5. WatchlistViewModel
let watchlistVM = WatchlistViewModel(store: store)
if let first = watchlistVM.movies.first {
    watchlistVM.markWatched(first)
}
print("Watchlist after watching one:", watchlistVM.movies.map(\.title))

// 6. TasteViewModel
let taste = TasteViewModel(store: store)
print("Top genres:", taste.topGenres.map { "\($0.name) \($0.count)" })
print("You're a:", taste.topEra ?? "nobody yet")

// 7. SpinViewModel
let spin = SpinViewModel(pool: store.movies)
spin.spin()
spin.finish()
if let pick = spin.pick, let index = spin.movies.firstIndex(where: { $0.id == pick.id }) {
    let center = (Double(index) + 0.5) * spin.sliceAngle
    let landing = (center + spin.rotation).truncatingRemainder(dividingBy: 360)
    print("Wheel:", spin.movies.count, "Pick:", pick.title, "Under pointer:", landing < 0.001 || landing > 359.999)
}