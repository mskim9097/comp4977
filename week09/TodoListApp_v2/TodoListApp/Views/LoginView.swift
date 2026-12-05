//
//  LoginView.swift
//  TodoListApp
//
//  Created by Medhat Elmasry on 2025-10-17.
//

import SwiftUI

struct LoginView: View {
    @StateObject var viewModel = LoginViewViewModel()
    @State private var showRegister = false
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    var body: some View {
    NavigationStack {
       GeometryReader { geo in
       VStack {
          // Header
           HeaderView(title: "todolist", subtitle: "Rememember", angle: 15, backColor: Color.pink)

          // Login Form
           Form {
               if !viewModel.errMsg.isEmpty {
                 Text(viewModel.errMsg)
                   .foregroundColor(.red)
               }

               TextField("Email", text: $viewModel.email)
               .textFieldStyle(RoundedBorderTextFieldStyle())
                      .autocapitalization(.none)
                      .autocorrectionDisabled()

               SecureField("Password", text: $viewModel.password)
               .textFieldStyle(RoundedBorderTextFieldStyle())

              // Landscape (compact height): button and sign-up link on one row
              if verticalSizeClass == .compact {
                  HStack {
                      loginButton
                      Spacer()
                      createAccount
                  }
                  // Keeps the button and the link separately tappable inside a Form row
                  .buttonStyle(.borderless)
              } else {
                  loginButton
                  createAccount
                      .frame(maxWidth: .infinity)
              }
           }
           // Regular width (iPad): form uses 60% of the width instead of stretching
           .frame(maxWidth: horizontalSizeClass == .regular ? geo.size.width * 0.6 : .infinity)
       }
       }
       // Same color as the Form so the narrower iPad form blends in
       .background(Color(.systemGroupedBackground).ignoresSafeArea())
       .navigationDestination(isPresented: $showRegister) {
          RegisterView()
       }
    }
    }

    var loginButton: some View {
        Button("Log In") {
            viewModel.login()
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
    }

    // Create Account
    var createAccount: some View {
        VStack {
            Text("New user?")
            // A Button (not NavigationLink) so it can sit beside "Log In" in one Form row
            Button("Create an account") {
               showRegister = true
            }
        }
    }
}


#Preview {
    LoginView()
}
