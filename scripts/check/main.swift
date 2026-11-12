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
