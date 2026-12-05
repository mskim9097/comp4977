//
//  ProfileView.swift
//  TodoListApp
//
//  Created by Medhat Elmasry on 2025-10-17.
//

import SwiftUI

struct ProfileView: View {
    @StateObject var viewModel = ProfileViewViewModel()
    
    var body: some View {
        NavigationStack {
           VStack {
               if let user = viewModel.user
               {
                  // Vertical layout when it fits, side-by-side when height is limited (landscape)
                  ViewThatFits {
                     VStack {
                        avatar
                        info(user)
                        logoutButton
                        Spacer()
                     }
                     HStack {
                        avatar
                        VStack {
                           info(user)
                           logoutButton
                        }
                     }
                  }
               } else {
                  Text("Loading Profile ...")
               }


           }
           .navigationTitle("Profile")
        }
        .onAppear {
            viewModel.fetchUser()
        }
    }
    
    // Avatar
    var avatar: some View {
       Image(systemName: "person.circle")
          .resizable()
          .aspectRatio(contentMode: .fit)
          .foregroundColor(Color.blue)
          .frame(width: 125, height: 125)
          .padding()
    }
    
    // Info: name, email, member since
    func info(_ user: User) -> some View {
       VStack(alignment: .leading) {
          HStack {
             Text("Name: ").bold()
             Text(user.name)
          }
          .padding()
          
          HStack {
             Text("Email: ").bold()
             Text(user.email)
          }
          .padding()
          
          HStack {
             Text("Member since: ").bold()
             Text("\(Date(timeIntervalSince1970: user.joined).formatted(date: .abbreviated, time: .shortened))")
          }
          .padding()
       }
       .padding()
    }
    
    // Log out
    var logoutButton: some View {
       Button("Logout") {
          viewModel.logout()
       }
       .tint(.red)
       .padding()
    }
}

#Preview {
    ProfileView()
}
