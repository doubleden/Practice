//
//  PracticeApp.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import SwiftUI
import SQLiteData

@main
struct PracticeApp: App {
    init() {
        prepareDependencies {
            do {
                try $0.bootstrapDatabase()
//                try $0.defaultDatabase.seed()
            } catch {
                fatalError("Error initializing database: \(error)")
            }
        }
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
