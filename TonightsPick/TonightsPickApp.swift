//
//  TonightsPickApp.swift
//  TonightsPick
//
//  Created by stud on 29/10/2026.
//

import SwiftUI

@main
struct TonightsPickApp: App {
    @State private var store: MovieStore = {
        let moviesURL = Bundle.main.url(forResource: "movies", withExtension: "json")!
        let saveURL = URL.documentsDirectory.appending(path: "saved.json")
        return try! MovieStore(moviesURL: moviesURL, saveURL: saveURL)
    }()

    var body: some Scene {
        WindowGroup {
            MainTabView(store: store)
        }
    }
}
