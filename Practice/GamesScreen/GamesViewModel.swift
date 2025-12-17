//
//  GamesViewModel.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import Foundation
import Observation
import SQLiteData

@MainActor
@Observable
final class GamesViewModel {
    
    @ObservationIgnored @FetchAll var rows: [Row]
    
    @ObservationIgnored
    @Dependency(\.defaultDatabase) private var database
    
    private let sheetCoordinator: SheetCoordinator
    private let appCoordinator: AppCoordinator
    
    init(appCoordinator: AppCoordinator, sheetCoordinator: SheetCoordinator) {
        self.appCoordinator = appCoordinator
        self.sheetCoordinator = sheetCoordinator
    }
    
    func deleteGame(at offsets: IndexSet) {
        withErrorReporting {
            try database.write { db in
                try Game.find(offsets.map { rows[$0].game.id })
                    .delete()
                    .execute(db)
            }
        }
    }
    
    func loadQuery() async {
        await withErrorReporting {
            try await $rows.load(
              Game
                .group(by: \.id)
                .leftJoin(Player.all) { $0.id.eq($1.gameId) }
                .order { $1.count().desc() }
                .select {
                  Row.Columns(
                    game: $0,
                    playersCount: $1.count()
                  )
                },
              animation: .default
            )
            .task
        }
    }
    
}

extension GamesViewModel {
    @Selection struct Row {
        let game: Game
        let playersCount: Int
    }
}

// MARK: - App Coordinator
extension GamesViewModel: GamesViewModelAppCoordinatorProtocol {
    func navigateToPage(_ page: AppCoordinator.Page) {
        appCoordinator.push(page)
    }
}

// MARK: - Sheet Coordinator
extension GamesViewModel: GamesViewModelSheetCoordinatorProtocol {
    func show(sheet: SheetCoordinator.Sheet) {
        sheetCoordinator.present(sheet)
    }
}
