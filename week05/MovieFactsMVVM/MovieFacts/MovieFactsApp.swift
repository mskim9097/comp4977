//
//  MovieFactsApp.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2026-10-08.
//

import SwiftUI
import SwiftData

@main
struct MovieFactsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Movie.self)
    }
}
