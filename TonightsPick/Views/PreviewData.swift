import Foundation

extension MovieStore {
    static var preview: MovieStore {
        let moviesURL = Bundle.main.url(forResource: "movies", withExtension: "json")!
        let saveURL = URL.temporaryDirectory.appending(path: "preview-saved.json")
        return try! MovieStore(moviesURL: moviesURL, saveURL: saveURL)
    }
}