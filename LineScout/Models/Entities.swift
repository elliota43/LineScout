//
//  Entities.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

enum Book: String, CaseIterable, Codable, Identifiable {
    case draftkings, fanduel, caesars, betmgm, pointsbet, pinnacle
    
    var id: String { rawValue }
    var display: String { rawValue.capitalized }
}

struct Moneyline: Hashable, Codable { let home: Odds; let away: Odds }

struct LineOdds: Hashable, Codable {
    let line: Double
    let odds: Odds
}

struct Spread: Hashable, Codable { 
    let home: LineOdds
    let away: LineOdds
}

struct Total: Hashable, Codable { 
    let over: LineOdds
    let under: LineOdds
}

struct Quote: Hashable, Codable, Identifiable {
    var id: String { book.rawValue + "_" + market.rawValue }
    let book: Book
    let market: Market
    let moneyline: Moneyline?
    let spread: Spread?
    let total: Total?
}

struct Game: Hashable, Codable, Identifiable {
    let id: String
    let sport: Sport
    let league: String
    let homeTeam: String
    let awayTeam: String
    let startTime: Date
    var quotes: [Quote]
}
