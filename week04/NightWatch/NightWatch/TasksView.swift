//
//  TasksView.swift
//  NightWatch
//
//  Created by MINSU KIM on 10/2/26.
//

import SwiftUI

struct TasksView: View {
    let data: [String]
    
    var body: some View {
        ForEach(data, id: \.self,
                content: { item in NavigationLink(item, destination: DetailsView(item: item)) }
        )
    }
}

#Preview {
    TasksView(data: DataModel.nightly)
}
