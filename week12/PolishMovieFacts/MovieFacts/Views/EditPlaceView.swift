//
//  EditPlaceView.swift
//  MovieFacts
//
//  Created by MINSU KIM on 2026-11-27.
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
            
        }
        .navigationTitle("Edit Place")
        .navigationBarTitleDisplayMode(.inline)
    }
    
}

#Preview {
    do {
        let previewer = try Previewer()
        
        return EditPlaceView(place: previewer.place)
            .modelContainer(previewer.container)
    } catch {
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}
