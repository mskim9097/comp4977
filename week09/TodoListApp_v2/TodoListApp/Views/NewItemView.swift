//
//  NewItemView.swift
//  TodoListApp
//
//  Created by Medhat Elmasry on 2025-10-16.
//

import SwiftUI
import FirebaseFirestore

struct NewItemView: View {
   @StateObject var viewModel = NewItemViewViewModel()
   @Binding var newItemPresented: Bool
   @Environment(\.verticalSizeClass) private var verticalSizeClass
   
    var body: some View {
       VStack {
          Text("New Item")
             .font(.largeTitle)
             .bold()
             .padding(.top, verticalSizeClass == .compact ? 20 : 100)
          
          Form {
             // Title
             TextField("Title", text: $viewModel.title)
                .textFieldStyle(DefaultTextFieldStyle())
             
             // Due Date
             DatePicker("Due Date", selection: $viewModel.dueDate)
                .datePickerStyle(GraphicalDatePickerStyle())
             
             // Button
             Button("Save")
             {
                if viewModel.canSave {
                   viewModel.save()
                   newItemPresented = false
                } else {
                   viewModel.showAlert = true
                }
             }
             .buttonStyle(.borderedProminent)
             .controlSize(.large)

             
          }
          .alert(isPresented: $viewModel.showAlert) {
             Alert(title: Text("Error"), message: Text(viewModel.errMsg))
          }
       }
    }
}

#Preview {
    NewItemView(newItemPresented: Binding(
      get: {return true},
      set: { _ in
      }
    ))
}
