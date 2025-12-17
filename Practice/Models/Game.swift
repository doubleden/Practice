//
//  Game.swift
//  Practice
//
//  Created by Denis Denisov on 16/12/25.
//

import Foundation
import SQLiteData

@Table
struct Game: Identifiable, Hashable {
    let id: UUID
    let title: String
}
