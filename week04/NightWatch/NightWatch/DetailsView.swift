//
//  DetailsView.swift
//  NightWatch
//
//  Created by MINSU KIM on 10/2/26.
//

import SwiftUI

struct DetailsView: View {
    let item: String
    var body: some View {
        Text(item)
        Text("This is a placeholder for some other details")
    }
}

#Preview {
    DetailsView(item: DataModel.nightly[0])
}
