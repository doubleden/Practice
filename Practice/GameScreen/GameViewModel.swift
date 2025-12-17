//
//  GameViewModel.swift
//  Practice
//
//  Created by Denis Denisov on 17/12/25.
//

import Foundation
import Observation
import SQLiteData

@Observable
final class GameViewModel {
    var game: Game
    
    var isNewPlayerAlertPresented = false
    var newPlayerName = ""
    var sortAscending = false {
        didSet {
            Task { await updateQuery() }
        }
    }
    
    @ObservationIgnored @FetchAll(Player.none) var players: [Player]

    private let sheetCoordinator: SheetCoordinator
    private let appCoordinator: AppCoordinator

    @ObservationIgnored @Dependency(\.defaultDatabase) private var database
    
    init(game: Game, appCoordinator: AppCoordinator, sheetCoordinator: SheetCoordinator) {
        self.game = game
        self.appCoordinator = appCoordinator
        self.sheetCoordinator = sheetCoordinator
    }
    
    func toggleSortButtonTapped() {
      sortAscending.toggle()
    }
    
    func addPlayerButtonTapped() {
        newPlayerName = ""
        isNewPlayerAlertPresented = true
    }
    
    func saveNewPlayer() {
        withErrorReporting {
            try database.write { db in
                try Player.insert {
                    Player.Draft(gameId: game.id, name: newPlayerName)
                }
                .execute(db)
            }
        }
        
        isNewPlayerAlertPresented = false
    }
    
    func deletePlayers(at offsets: IndexSet) {
      withErrorReporting {
        try database.write { db in
          try Player.find(offsets.map { players[$0].id })
            .delete()
            .execute(db)
        }
      }
    }

    
    func decrementButtonTapped(for player: Player) {
        withErrorReporting {
            try database.write { db in
                try Player
                    .find(player.id)
                    .update { $0.score -= 1 }
                    .execute(db)
            }
        }
    }
    
    func incrementButtonTapped(for player: Player) {
        withErrorReporting {
            try database.write { db in
                try Player
                    .find(player.id)
                    .update { $0.score += 1 }
                    .execute(db)
            }
        }
    }

    func updateQuery() async {
        await withErrorReporting {
            let _ = try await $players.load(
                Player
                    .where { $0.gameId.eq(game.id) }
                    .order {
                        if sortAscending {
                            $0.score.asc()
                        } else {
                            $0.score.desc()
                        }
                    },
                animation: .linear
            )
        }
    }

}

// MARK: - App Coordinator
extension GameViewModel: GameViewModelAppCoordinatorProtocol {
    func navigateBackToRoot() {
        appCoordinator.removeAllPages()
    }
}

// MARK: - Sheet Coordinator
extension GameViewModel: GameViewModelSheetCoordinatorProtocol {
    
}
