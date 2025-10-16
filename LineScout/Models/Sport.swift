//
//  Sport.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

enum Sport: String, CaseIterable, Codable, Identifiable {
    case nfl, nba, mlb, nhl, ncaaf, ncaab
    var id: String { rawValue }
    var display: String {
        switch self {
        case .nfl: "NFL"; case .nba: "NBA"; case .mlb: "MLB"; case .nhl: "NHL"; case .ncaaf: "NCAA Football"; case .ncaab: "NCAA Basketball"
        }
    }
}
