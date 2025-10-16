//
//  Odds.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

enum OddsFormat: String, CaseIterable { case american, decimal }

struct Odds: Hashable, Codable {
    var decimal: Double
    init(decimal: Double) { self.decimal = decimal }
    init(american: Int) { self.decimal = Odds.decimal(fromAmerican: american)}
    
    static func decimal(fromAmerican a: Int) -> Double {
        if a > 0 { return 1.0 + 100.0 / Double(a) } else { return 1.0 + Double(-a) / 100.0 }
    }
    
    static func american(fromDecimal d: Double) -> Int {
        if d >= 2.0 { return Int(round(100.0 * (d - 1.0)) )} else { return Int(round(-100.0 / (d - 1.0)))}
    }
    
    func formatted(_ fmt: OddsFormat) -> String {
        switch fmt {
        case .american:
            let a = Odds.american(fromDecimal: decimal)
            return (a > 0 ? "+" : "") + String(a)
        case .decimal:
            return String(format: "%.2f", decimal)
        }
    }
    
    var impliedProbability: Double {
        1.0 / decimal
    }
}

