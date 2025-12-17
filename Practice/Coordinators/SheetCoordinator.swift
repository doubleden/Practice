//
//  SheetCoordinator.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI
import Observation

@Observable
final class SheetCoordinator {
    var activeSheet: Sheet?
    
    func present(_ sheet: Sheet) {
        activeSheet = sheet
    }
    
    func dismiss() {
        activeSheet = nil
    }
}

// MARK: - Enum Sheet
extension SheetCoordinator {
    enum Sheet: Identifiable {
        case addGame
        
        var id: UUID { UUID() }
    }
}

// MARK: - GamesViewModel Protocols
protocol GamesViewModelSheetCoordinatorProtocol {
    func show(sheet: SheetCoordinator.Sheet) 
}

// MARK: - AddGameViewModel Protocols
protocol AddGameViewModelSheetCoordinatorProtocol {
    func dismiss()
}

// MARK: - GamesViewModel Protocols
protocol GameViewModelSheetCoordinatorProtocol {
    
}
