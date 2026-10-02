//
//  ContentView.swift
//  NightWatch
//
//  Created by Medhat Elmasry on 2026-09-25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        HStack {
            VStack (alignment: .leading) {
                NavigationView {
                    List {
                        SectionTitleView(symbolSystemName: "moon.stars", headerText: "Nightly Tasks")
                        TasksView(data: DataModel.nightly)
                        
                        SectionTitleView(symbolSystemName: "sunset", headerText: "Weekly Tasks")
                        TasksView(data: DataModel.weekly)
                        
                        SectionTitleView(symbolSystemName: "moon.stars", headerText: "Monthly Tasks")
                        TasksView(data: DataModel.monthly)
                        
                    }
                    .navigationTitle("Home")
                }
            }
            .padding()
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
