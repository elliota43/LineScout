//
//  BestLinePicker.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

struct BestLinePicker {
    static func bestMoneyLine(for game: Game) -> (home: Quote?, away: Quote?) {
        let mlQuotes = game.quotes.filter { $0.market == .moneyline && $0.moneyline != nil}
        let bestHomeForBettor = mlQuotes.max { $0.moneyline!.home.decimal < $1.moneyline!.home.decimal }
        let bestAway = mlQuotes.max { $0.moneyline!.away.decimal < $1.moneyline!.away.decimal }
        return (bestHomeForBettor, bestAway)    }
}
