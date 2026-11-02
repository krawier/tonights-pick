import Foundation

// Paths are relative to the repo root (run via scripts/check.sh)
let moviesURL = URL(fileURLWithPath: "TonightsPick/Resources/movies.json")
let saveURL = FileManager.default.temporaryDirectory.appendingPathComponent("tonights-pick-check.json")
try? FileManager.default.removeItem(at: saveURL)   // clean start

// 1. Models and filter
let store = try MovieStore(moviesURL: moviesURL, saveURL: saveURL)
print("Loaded \(store.movies.count) movies")

var filter = MovieFilter()
filter.genres = ["Horror"]
filter.eras = ["90s"]
print("90s horror:", store.movies.filter { filter.matches($0) }.map(\.title))

// 2. Watchlist and saving
store.addToWatchlist("scream-1996")
store.addToWatchlist("rubber-2010")
store.addToWatchlist("scream-1996")   // duplicate, should be ignored
store.markWatched("rubber-2010")
print("Watchlist:", store.watchlist.map(\.title))
print("Watched:", store.watched.map(\.title))

// New store with the same save file: did the data survive?
let reloaded = try MovieStore(moviesURL: moviesURL, saveURL: saveURL)
print("After reload:", reloaded.watchlist.map(\.title), reloaded.watched.map(\.title))