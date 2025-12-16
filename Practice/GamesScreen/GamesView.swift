//
//  GamesView.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI
import SQLiteData

struct GamesView: View {
    @State var gamesVM: GamesViewModel
    
    var body: some View {
        List {
            ForEach(gamesVM.games) { game in
                Text(game.title)
            }
            .onDelete { offset in
                Task {
                    try await gamesVM.deleteGame(at: offset)
                }
            }
        }
        .navigationTitle("Games")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { gamesVM.show(sheet: .addGame) }) {
                    Label("Add Game", systemImage: "plus")
                }
            }
        }
    }
}

#Preview {
    let _ = prepareDependencies {
        try! $0.bootstrapDatabase()
        try! $0.defaultDatabase.seed()
    }
    
    NavigationStack {
        GamesView(gamesVM: GamesViewModel(appCoordinator: AppCoordinator(), sheetCoordinator: SheetCoordinator()))
    }
}
