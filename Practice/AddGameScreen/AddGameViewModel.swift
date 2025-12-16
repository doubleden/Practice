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
    @Dependency(\.storageService) var storageService
    
    private let sheetCoordinator: SheetCoordinator
    
    init(sheetCoordinator: SheetCoordinator) {
        self.sheetCoordinator = sheetCoordinator
    }
    
    func saveGame() async throws {
        let draft = Game.Draft(title: gameTitle)
        
        try await storageService.write { db in
            try Game
                .insert { draft }
                .execute(db)
        }
    }
}

// MARK: - Sheet Coordinator
extension AddGameViewModel: AddGameViewModelSheetCoordinatorProtocol {
    func dismiss() {
        sheetCoordinator.dismiss()
    }
}
