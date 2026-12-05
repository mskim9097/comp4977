//
//  PlaceMapView.swift
//  MovieFacts
//
//  Created by Medhat Elmasry on 2026-11-27.
//

import SwiftUI
import MapKit

// Map centred on a place, zoomed to street level.
// When `isEditable` is true, tapping the map moves the pin and updates the place's coordinates.
struct PlaceMapView: View {
   let place: Place
   var isEditable = false
   @State private var position: MapCameraPosition
   // Set when the coordinate changed from a map tap, so the camera keeps its current zoom/pan
   @State private var changedByTap = false
   
   init(place: Place, isEditable: Bool = false) {
      self.place = place
      self.isEditable = isEditable
      _position = State(initialValue: .region(Self.region(for: place)))
   }
   
   var coordinate: CLLocationCoordinate2D {
      CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude)
   }
   
   // 0.01 degrees is roughly a 1 km wide view
   static func region(for place: Place) -> MKCoordinateRegion {
      MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude),
                         span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01))
   }
   
   var body: some View {
      MapReader { proxy in
         Map(position: $position) {
            Marker(place.name, coordinate: coordinate)
         }
         .onTapGesture { screenPoint in
            guard isEditable, let tapped = proxy.convert(screenPoint, from: .local) else { return }
            changedByTap = true
            place.latitude = tapped.latitude
            place.longitude = tapped.longitude
         }
      }
      .frame(height: 250)
      // Move the camera when the coordinates change, unless the change came from tapping the map
      .onChange(of: [place.latitude, place.longitude]) {
         if changedByTap {
            changedByTap = false
         } else {
            position = .region(Self.region(for: place))
         }
      }
   }
}

#Preview {
   PlaceMapView(place: Place(name: "Colossus Theatre", city: "Langley", latitude: 49.1682531, longitude: -122.6655221), isEditable: true)
}
