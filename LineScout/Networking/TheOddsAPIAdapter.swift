//
//  TheOddsAPIAdapter.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

final class TheOddsAPIAdapter: OddsProvider {
    private let apiKey: String
    
    init(apiKey: String) { self.apiKey = apiKey }
    
    func fetchUpcomingGames(sport: Sport, markets: [Market]) async throws -> [Game] {
        
        // TODO: implement using sportsbook api
        // example endpoint
        
        try await Task.sleep(nanoseconds: 150_000_000)
        return MockOddsProvider.shared.mockGames(for: sport, markets: markets)
    }
}
