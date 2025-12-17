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
    @ObservationIgnored
    @FetchAll(animation: .linear) var games: [Game]
    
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
                try Game.find(offsets.map { games[$0].id })
                    .delete()
                    .execute(db)
            }
        }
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
