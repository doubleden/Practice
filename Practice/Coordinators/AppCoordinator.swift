//
//  AppCoordinator.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI
import Observation

@Observable
final class AppCoordinator {
    var navigationPath = NavigationPath()
    
    func push(_ page: Page) {
        navigationPath.append(page)
    }
    
    func removeAllPages() {
        navigationPath.removeLast(navigationPath.count)
    }
}

// MARK: - Enum Page
extension AppCoordinator {
    enum Page: Hashable {
        case game(Game)
    }
}

// MARK: - GamesViewModel Protocols
protocol GamesViewModelAppCoordinatorProtocol {
    func navigateToPage(_ page: AppCoordinator.Page)
}

// MARK: - GameViewModel Protocols
protocol GameViewModelAppCoordinatorProtocol {
    func navigateBackToRoot()
}
