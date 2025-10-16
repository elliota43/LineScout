//
//  Market.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

enum Market: String, CaseIterable, Codable, Identifiable {
    case moneyline, spread, total
    var id: String { rawValue }
    var display: String { rawValue.capitalized }
}
