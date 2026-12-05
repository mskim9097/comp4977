//
//  TodoListItemsView.swift
//  TodoListApp
//
//  Created by Medhat Elmasry on 2025-10-17.
//

import SwiftUI

struct SingleItemView: View {
    @StateObject var viewModel = SingleItemViewViewModel()
    let item: TodoListItem
    
    var body: some View {
        HStack {
           VStack(alignment: .leading) {
              Text(item.title)
                 .font(.body)
              
              Text("\(Date(timeIntervalSince1970: item.dueDate).formatted(date: .abbreviated, time: .shortened))")
                 .font(.footnote)
                 .foregroundColor(Color.secondary)
           }

           Spacer()

           Button {
              // action
               viewModel.toggleIsDone(item: item)   
           } label: {
              Image(systemName:
                     item.isDone ? "checkmark.circle.fill" : "circle")
              .foregroundColor(Color.blue)
           }
        }

    }
}


#Preview {
   var todo = TodoListItem(id: "123", title: "Buy Flour", dueDate: Date().timeIntervalSince1970, createdDate: Date().timeIntervalSince1970, isDone: false)
   SingleItemView ( item: todo)
}


