//
//  OddsProvider.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

protocol OddsProvider {
    func fetchUpcomingGames(sport: Sport, markets: [Market]) async throws -> [Game]
}
