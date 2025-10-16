//
//  ArbitrageVM.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//


import Foundation
import SwiftUI


@MainActor
final class ArbitrageVM: ObservableObject {
    @Published var bankroll: Double = 100
    @Published var results: [ArbitrageResult] = []


    func scanMoneyline(game: Game) {
        // Clear previous results
        results = []
        
        let mlQuotes = game.quotes.compactMap { q -> (Book, Moneyline)? in
            guard q.market == .moneyline, let ml = q.moneyline else { return nil }
            return (q.book, ml)
        }
        
        var best: ArbitrageResult? = nil
        for (i, a) in mlQuotes.enumerated() {
            for (j, b) in mlQuotes.enumerated() where j > i {
                if let arb = ArbitrageEngine.twoWay(home: a.1.home, away: b.1.away, invest: bankroll) {
                    if best == nil || arb.guaranteedProfit > best!.guaranteedProfit { 
                        best = arb 
                    }
                }
                if let arb2 = ArbitrageEngine.twoWay(home: b.1.home, away: a.1.away, invest: bankroll) {
                    if best == nil || arb2.guaranteedProfit > best!.guaranteedProfit { 
                        best = arb2 
                    }
                }
            }
        }
        
        results = best.map { [$0] } ?? []
    }
}
