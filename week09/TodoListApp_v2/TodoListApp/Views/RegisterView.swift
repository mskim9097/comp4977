//
//  RegisterView.swift
//  TodoListApp
//
//  Created by Medhat Elmasry on 2025-10-17.
//

import SwiftUI

struct RegisterView: View {
    @StateObject var viewModel = RegisterViewViewModel()
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    var body: some View {
        GeometryReader { geo in
        VStack {
            // Header
            HeaderView(title: "Register", subtitle: "Start organizing todos", angle: -15, backColor: .orange)

            // Register Form
            Form {
                if !viewModel.errMsg.isEmpty {
                  Text(viewModel.errMsg)
                    .foregroundColor(.red)
                }

                TextField("Full Name", text: $viewModel.name)
                 .textFieldStyle(DefaultTextFieldStyle())
                 .autocorrectionDisabled()

                TextField("Email Address", text: $viewModel.email)
                 .textFieldStyle(DefaultTextFieldStyle())
                 .autocapitalization(.none)
                 .autocorrectionDisabled()

                SecureField("Password", text: $viewModel.password)
                 .textFieldStyle(DefaultTextFieldStyle())

              Button("Create Account") {
                  viewModel.register()
              }
                 .buttonStyle(.borderedProminent)
                 .controlSize(.large)
                 .padding()
            }
            // Regular width (iPad): form uses 60% of the width instead of stretching
            .frame(maxWidth: horizontalSizeClass == .regular ? geo.size.width * 0.6 : .infinity)
        }
        }
        // Same color as the Form so the narrower iPad form blends in
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    RegisterView()
}
