//
//  RootView.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI

struct RootView: View {
    @State private var appCoordinator = AppCoordinator()
    @State private var sheetCoordinator = SheetCoordinator()
    
    var body: some View {
        NavigationStack(path: $appCoordinator.navigationPath) {
            ZStack {
                GamesView(
                    gamesVM: GamesViewModel(
                        appCoordinator: appCoordinator,
                        sheetCoordinator: sheetCoordinator
                    )
                )
            }
            .navigationDestination(
                for: AppCoordinator.Page.self
            ) { page in
                switch page {
                case .dayInfo:
                    EmptyView()
                }
            }
            .sheet(item: $sheetCoordinator.activeSheet) { sheet in
                switch sheet {
                case .addGame:
                    AddGameView(
                        addGameVM: AddGameViewModel(
                            sheetCoordinator: sheetCoordinator
                        )
                    )
                }
            }
        }
    }
}

#Preview {
    RootView()
}
