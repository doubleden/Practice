//
//  Player.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import Foundation
import SQLiteData

@Table
struct Player: Identifiable {
    let id: UUID
    let gameId: Game.ID
    var name = ""
    var score = 0
}
