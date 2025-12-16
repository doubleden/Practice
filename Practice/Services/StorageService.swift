//
//  StorageService.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import Foundation
import Dependencies
import SQLiteData

typealias dbCallback = @Sendable (_ db: Database) throws -> Void

struct StorageService {
    var write: @Sendable (dbCallback) async throws -> Void
}

extension StorageService: DependencyKey {
    static let liveValue: StorageService = .init(
        write: { closure in
            @Dependency(\.defaultDatabase) var database
            
            try database.write { db in
                try closure(db)
            }
        }
    )
    
    static let previewValue: StorageService = .init(
        write: { _ in }
    )
}

extension DependencyValues {
    var storageService: StorageService {
        get { self[StorageService.self] }
        set { self[StorageService.self] = newValue }
    }
}
