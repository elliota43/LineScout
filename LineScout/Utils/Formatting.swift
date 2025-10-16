//
//  Formatting.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

struct Money { static func format(_ x: Double) -> String { String(format: "$%.2f", x) } }

extension Date {
    func shortTime() -> String {
        let f = DateFormatter(); f.dateStyle = .none; f.timeStyle = .short
        return f.string(from: self)
    }
}
