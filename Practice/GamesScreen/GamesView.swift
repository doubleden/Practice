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
    @State var isPresented: Bool = false
    
    var body: some View {
        List {
            ForEach(gamesVM.games) { game in
                Text(game.title)
            }
            .onDelete(perform: gamesVM.deleteGame)
        }
        .navigationTitle("Games")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { /*gamesVM.show(sheet: .addGame)*/ isPresented.toggle() }) {
                    Label("Add Game", systemImage: "plus")
                }
            }
        }
        .sheet(isPresented: $isPresented) {
            AddGameView(
                addGameVM: AddGameViewModel(
                    sheetCoordinator: SheetCoordinator()
                )
            )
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
