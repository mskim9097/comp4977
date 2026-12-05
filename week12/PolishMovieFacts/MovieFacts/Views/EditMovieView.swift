//
//  EditMovieView.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2025-08-30.
//

import SwiftUI
import SwiftData
import PhotosUI

struct EditMovieView: View {
    @Bindable var movie: Movie
    @Query(sort: [
        SortDescriptor(\Place.name),
        SortDescriptor(\Place.city)
    ]) var places: [Place]
    @Environment(\.modelContext) var modelContext
    @Binding var navigationPath: NavigationPath
    @State private var selectedItem: PhotosPickerItem?
    
    var body: some View {
        Form {
            Section {
                if let imageData = movie.photo, let uiImage = UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                }
                
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    Label("Select a photo", systemImage: "person")
                }
            }
            Section("Where did you watch the movie?") {
                Picker("Watched at", selection: $movie.seenAt) {
                    Text("Unknown place")
                        .tag(Optional<Place>.none)
                    
                    if places.isEmpty == false {
                        Divider()
                        
                        ForEach(places) { place in
                            Text(place.name)
                                .tag(Optional(place))
                        }
                    }
                }
                Button("Add a new place", action: addPlace)
            }
            Section {
                TextField("Title", text: $movie.title)
                    .textContentType(.name)
                
                TextField("Year", text: Binding(
                    get: {
                        movie.year == 0 ? "" : String(movie.year)
                    },
                    set: {
                        if let value = Int($0) {
                            movie.year = value
                        } else if $0.isEmpty {
                            movie.year = 0
                        }
                    }
                ))
                .textContentType(.birthdateYear)
                .keyboardType(.numberPad)
            }
        }
        .navigationDestination(for: Place.self) { place in
            EditPlaceView(place: place)
        }
        .onChange(of: selectedItem, loadPhoto)
        
    }
    
    func addPlace() {
        let place = Place(name: "", city: "")
        modelContext.insert(place)
        navigationPath.append(place)
    }
    func loadPhoto() {
        Task { @MainActor in
            movie.photo = try await selectedItem?.loadTransferable(type: Data.self)
        }
    }
    
    
}

#Preview {
    do {
        let previewer = try Previewer()
        
        return EditMovieView(movie: previewer.movie, navigationPath: .constant(NavigationPath()))
            .modelContainer(previewer.container)
    } catch {
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}
