//
//  RootView.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI

struct RootView: View {
    @StateObject private var appCoordinator = AppCoordinator()
    @StateObject private var sheetCoordinator = SheetCoordinator()
    
    var body: some View {
        NavigationStack(path: $appCoordinator.navigationPath) {
            EmptyView()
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
                case .eventDetails:
                    EmptyView()
                case .workoutDetails:
                    EmptyView()
                }
            }
        }
    }
}

#Preview {
    RootView()
}
