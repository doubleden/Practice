//
//  SheetCoordinator.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI

final class SheetCoordinator: ObservableObject {
    @Published var activeSheet: Sheet?
    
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
        case eventDetails
        case workoutDetails
        
        var id: UUID { UUID() }
    }
}

// MARK: - Protocols
protocol DayInfoViewModelSheetCoordinator {
    func show(_ sheet: SheetCoordinator.Sheet)
}
