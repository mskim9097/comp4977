//
//  EditPlaceView.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2026-11-27.
//

import SwiftUI
import SwiftData

struct EditPlaceView: View {
   @Bindable var place: Place
   
   var body: some View {
      Form {
         Section {
            TextField("Name of place", text: $place.name)
            TextField("City", text: $place.city)
         }
         
         Section("Location") {
            TextField("Latitude", value: $place.latitude, format: .number)
               .keyboardType(.numbersAndPunctuation)
            TextField("Longitude", value: $place.longitude, format: .number)
               .keyboardType(.numbersAndPunctuation)
         }
         
         // Tap the map to move the pin; typing coordinates moves the pin and camera
         Section {
            PlaceMapView(place: place, isEditable: true)
         }
      }
      .navigationTitle("Edit Place")
      .navigationBarTitleDisplayMode(.inline)
   }
}

#Preview {
   EditPlaceView(place: Place(name: "Colossus Theatre", city: "Langley", latitude: 49.1682531, longitude: -122.6655221))
}
   
