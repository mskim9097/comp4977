//
//  HeaderView.swift
//  TodoListApp
//
//  Created by Medhat Elmasry on 2025-10-17.
//

import SwiftUI

struct HeaderView: View {
   @Environment(\.verticalSizeClass) private var verticalSizeClass

   let title: String
   let subtitle: String
   let angle: Double
   let backColor: Color

   var body: some View {
      // GeometryReader replaces UIScreen.main.bounds so the banner follows the
      // space it is given (rotation, iPad, split view)
      GeometryReader { geo in
         ZStack {
            RoundedRectangle(cornerRadius: 0)
               .foregroundColor(backColor)
               .frame(width: geo.size.width * 3, height: geo.size.height * 2)
               .rotationEffect(Angle(degrees: angle))
               .offset(y: -geo.size.height / 2)

            VStack {
               Text(title)
                  .font(.largeTitle)
                  .foregroundColor(.white)
                  .bold()

               Text(subtitle)
                  .font(.title)
                  .foregroundColor(.white)
            }
         }
         .frame(width: geo.size.width, height: geo.size.height)
         .clipped()
      }
      // Shorter banner in landscape (compact height)
      .frame(height: verticalSizeClass == .compact ? 140 : 250)
      .ignoresSafeArea(edges: [.top, .horizontal])
   }
}

#Preview {
   HeaderView(
      title: "Title", subtitle: "Subtitle", angle: 15, backColor: .brown
   )
}
