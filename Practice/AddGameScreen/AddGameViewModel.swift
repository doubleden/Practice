//
//  AddGameViewModel.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import Foundation
import Observation
import SQLiteData

@MainActor
@Observable
final class AddGameViewModel {
    var gameTitle = ""
    
    @ObservationIgnored
    @Dependency(\.defaultDatabase) private var database
    
    private let sheetCoordinator: SheetCoordinator
    
    init(sheetCoordinator: SheetCoordinator) {
        self.sheetCoordinator = sheetCoordinator
    }
    
    func saveGame() {
        withErrorReporting {
            try database.write { db in
                try Game
                    .insert { Game.Draft(title: gameTitle) }
                    .execute(db)
            }
        }
    }
}

// MARK: - Sheet Coordinator
extension AddGameViewModel: AddGameViewModelSheetCoordinatorProtocol {
    func dismiss() {
        sheetCoordinator.dismiss()
    }
}
