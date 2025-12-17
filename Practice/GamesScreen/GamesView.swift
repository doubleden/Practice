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
            ForEach(gamesVM.rows, id: \.game.id) { row in
                Button(action: { gamesVM.navigateToPage(.game(row.game)) }) {
                    HStack {
                        Text(row.game.title)
                        Spacer()
                        Group {
                            Text(row.playersCount.formatted())
                            Image(systemName: "person.2.fill")
                        }
                        .foregroundStyle(Color(.gray))
                    }
                }
            }
            .onDelete(perform: gamesVM.deleteGame)
        }
        .navigationTitle("Games")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: { gamesVM.show(sheet: .addGame) }) {
                    Label("Add Game", systemImage: "plus")
                }
            }
        }
        .task {
            await gamesVM.loadQuery()
        }
    }
}

#Preview {
    @Previewable @State var sheetCoordinator = SheetCoordinator()
    
    let _ = prepareDependencies {
        try! $0.bootstrapDatabase()
        try! $0.defaultDatabase.seed()
    }
    
    
    NavigationStack {
        ZStack {
            GamesView(gamesVM: GamesViewModel(appCoordinator: AppCoordinator(), sheetCoordinator: sheetCoordinator))
        }
        .sheet(item: $sheetCoordinator.activeSheet) { _ in
            AddGameView(addGameVM: AddGameViewModel(sheetCoordinator: sheetCoordinator))
        }
    }
}
