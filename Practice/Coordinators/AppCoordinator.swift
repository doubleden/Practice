//
//  AppCoordinator.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI

final class AppCoordinator: ObservableObject {
    @Published var navigationPath = NavigationPath()
    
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
        case dayInfo
    }
}

// MARK: - ViewModels Protocols
protocol CalendarViewModelAppCoordinatorProtocol {
    func navigateToPage(_ page: AppCoordinator.Page)
}

protocol DayInfoViewModelAppCoordinatorProtocol {
    func navigateBackToRoot()
}
