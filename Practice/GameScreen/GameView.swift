//
//  GameView.swift
//  Practice
//
//  Created by Denis Denisov on 17/12/25.
//

import SwiftUI
import SQLiteData

struct GameView: View {
    @State var gameVM: GameViewModel
    
    var body: some View {
        Form {
            if !gameVM.$players.isLoading, gameVM.players.isEmpty {
            ContentUnavailableView {
              Label("No players", systemImage: "person.3.fill")
            } description: {
              Button("Add player") { gameVM.addPlayerButtonTapped() }
            }
          } else {
            Section {
                ForEach(gameVM.players) { player in
                HStack {
                  Button {
                    //Action
                  } label: {
//                    if let image = UIImage(data: nil) {
//                      Image(uiImage: image)
//                        .resizable()
//                        .scaledToFill()
//                    } else {
                      Rectangle()
//                    }
                  }
                  .foregroundStyle(Color.gray)
                  .frame(width: 44, height: 44)
                  .clipShape(Circle())
                  .transaction { $0.animation = nil }
                  
                  Text(player.name)
                  Spacer()
                  Button {
                      gameVM.decrementButtonTapped(for: player)
                  } label: {
                    Image(systemName: "minus")
                  }
                  Text("\(player.score)")
                  Button {
                      gameVM.incrementButtonTapped(for: player)
                  } label: {
                    Image(systemName: "plus")
                  }
                }
                .buttonStyle(.borderless)
              }
                .onDelete(perform: gameVM.deletePlayers)
            } header: {
              HStack {
                Text("Players")
                Spacer()
                Button {
                    gameVM.toggleSortButtonTapped()
                } label: {
                    Image(systemName: gameVM.sortAscending ? "arrow.down" : "arrow.up")
                }
              }
            }
          }
        }
        .navigationTitle(gameVM.game.title)
        .toolbar {
          ToolbarItem {
            Button {
              //Action
            } label: {
              Image(systemName: "square.and.arrow.up")
            }
          }
          ToolbarItem {
            Button {
                gameVM.addPlayerButtonTapped()
            } label: {
              Image(systemName: "plus")
            }
            .alert("New player", isPresented: $gameVM.isNewPlayerAlertPresented) {
                TextField("Player name", text: $gameVM.newPlayerName)
                Button("Save") { gameVM.saveNewPlayer() }
              Button("Cancel", role: .cancel) { }
            }
          }
        }
        .task {
            await gameVM.updateQuery()
        }
      }
}

#Preview {
    @Previewable @State var sheetCoordinator = SheetCoordinator()
    
    let game = prepareDependencies {
        $0.defaultDatabase = try! appDatabase()
        try! $0.defaultDatabase.seed()
        return try! $0.defaultDatabase.read { db in
          try Game.fetchOne(db)!
        }
      }
    
    
    NavigationStack {
        ZStack {
            GameView(gameVM: GameViewModel(game: game, appCoordinator: AppCoordinator(), sheetCoordinator: sheetCoordinator))
        }
        .sheet(item: $sheetCoordinator.activeSheet) { _ in
            EmptyView()
        }
    }
}
