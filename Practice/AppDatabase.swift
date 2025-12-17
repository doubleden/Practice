//
//  SQLiteDataConfiguration.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import Foundation
import SQLiteData

func appDatabase() throws -> any DatabaseWriter {
    var configuration = Configuration()
    configuration.prepareDatabase { db in
        #if DEBUG
        db.trace {
            print($0.expandedDescription)
        }
        #endif
    }
    let database = try SQLiteData.defaultDatabase()
    var migrator = DatabaseMigrator()
    #if DEBUG
    migrator.eraseDatabaseOnSchemaChange = true
    #endif
    migrator.registerMigration("Create 'games' and 'players' tables") { db in
        try #sql(
          """
          CREATE TABLE "games" (
            "id" TEXT PRIMARY KEY NOT NULL ON CONFLICT REPLACE DEFAULT (uuid()),
            "title" TEXT NOT NULL DEFAULT ''
          ) STRICT
          """
        )
        .execute(db)
        try #sql(
          """
          CREATE TABLE "players" (
            "id" TEXT PRIMARY KEY NOT NULL ON CONFLICT REPLACE DEFAULT (uuid()),
            "gameID" TEXT NOT NULL REFERENCES "games"("id") ON DELETE CASCADE,
            "name" TEXT NOT NULL DEFAULT '',
            "score" INTEGER NOT NULL DEFAULT 0
          ) STRICT
          """
        )
        .execute(db)
        try #sql(
          """
          CREATE INDEX "index_players_on_gameID" ON "players"("gameID")
          """
        )
        .execute(db)
    }
    try migrator.migrate(database)
    return database
}

extension DependencyValues {
    mutating func bootstrapDatabase() throws {
        defaultDatabase = try appDatabase()
    }
}

extension DatabaseWriter {
    func seed() throws {
        try write { db in
            guard try Game.fetchAll(db).isEmpty else { return }
            try db.seed {
                Game.Draft(id: UUID(1), title: "Family gin rummy")
                Game.Draft(id: UUID(2), title: "Weekly poker night")
                Game.Draft(id: UUID(3), title: "Mahjong with grandma")
                
                Player.Draft(gameId: UUID(1), name: "Blob", score: 20)
                Player.Draft(gameId: UUID(2), name: "Blob Jr", score: 2)
                Player.Draft(gameId: UUID(3), name: "Blob Sr", score: 50)
            }
        }
    }
}
