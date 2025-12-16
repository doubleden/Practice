//
//  AddGameView.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI

struct AddGameView: View {
    @State var addGameVM: AddGameViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    Text("Game title")
                    Spacer()
                }
                TextField("", text: $addGameVM.gameTitle)
                    .textFieldStyle(.roundedBorder)
                
                Spacer()
            }
            .padding()
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        addGameVM.dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        Task {
                            try await addGameVM.saveGame()
                            addGameVM.dismiss()
                        }
                    }
                    .disabled(addGameVM.gameTitle.isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddGameView(addGameVM: AddGameViewModel(sheetCoordinator: SheetCoordinator()))
}
