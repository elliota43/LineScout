//
//  OddsRepository.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

final class OddsRepository {
    private let provider: OddsProvider
    private var cache: [Sport: [Game]] = [:]
    private var lastFetch: [Sport: Date] = [:]
    private let cacheTTL: TimeInterval = 60
    
    init(provider: OddsProvider) { self.provider = provider }
    
    func getGames(sport: Sport, markets: [Market], force: Bool = false) async throws -> [Game] {
        if !force, let ts = lastFetch[sport], Date().timeIntervalSince(ts) < cacheTTL, let g = cache[sport] {
            return g
        }
        
        let fetched = try await provider.fetchUpcomingGames(sport: sport, markets: markets)
        
        cache[sport] = fetched
        lastFetch[sport] = Date()
        return fetched
    }
}
