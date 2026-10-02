//
//  SectionTitleView.swift
//  NightWatch
//
//  Created by MINSU KIM on 10/2/26.
//

import SwiftUI

struct SectionTitleView: View {
    let symbolSystemName: String
    let headerText: String
    
    var body: some View {
        HStack {
            Image(systemName: symbolSystemName)
                .foregroundColor(.purple)
                .fontWeight(.heavy)
            Text(headerText)
                .font(.title)
                .foregroundColor(.purple)
                .fontWeight(.heavy)
        }
    }
}

#Preview {
    SectionTitleView(symbolSystemName: "moon", headerText: "Check the windows")
}
