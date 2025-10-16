//
//  MockOddsProvider.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation

final class MockOddsProvider: OddsProvider {
    static let shared = MockOddsProvider()
    
    func fetchUpcomingGames(sport: Sport, markets: [Market]) async throws -> [Game] {
        mockGames(for: sport, markets: markets)
    }
    
    func mockGames(for sport: Sport, markets: [Market]) -> [Game] {
        let now = Date().addingTimeInterval(3600)
        
        let teamPairs = [
            ("Lakers", "Warriors"),
            ("Celtics", "Heat"),
            ("Nuggets", "Suns"),
            ("Yankees", "Red Sox"),
            ("Dodgers", "Giants"),
            ("Chiefs", "Bills"),
            ("Cowboys", "Eagles"),
            ("Bruins", "Maple Leafs"),
            ("Avalanche", "Golden Knights")
        ]
        
        let games = teamPairs.prefix(3).enumerated().map { index, teams in
            let (awayTeam, homeTeam) = teams
            let gameTime = now.addingTimeInterval(TimeInterval(index * 3600))
            
            // Create different odds scenarios for variety
            let oddsScenarios = [
                // Scenario 1: Potential arbitrage opportunity
                [
                    Quote(book: .draftkings, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: -110), away: Odds(american: +105)),
                          spread: nil, total: nil),
                    Quote(book: .fanduel, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: +110), away: Odds(american: -105)),
                          spread: nil, total: nil),
                    Quote(book: .caesars, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: -115), away: Odds(american: +110)),
                          spread: nil, total: nil)
                ],
                // Scenario 2: Close odds
                [
                    Quote(book: .draftkings, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: -108), away: Odds(american: +108)),
                          spread: nil, total: nil),
                    Quote(book: .fanduel, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: -110), away: Odds(american: +110)),
                          spread: nil, total: nil),
                    Quote(book: .betmgm, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: -112), away: Odds(american: +112)),
                          spread: nil, total: nil)
                ],
                // Scenario 3: Another potential arbitrage
                [
                    Quote(book: .draftkings, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: -105), away: Odds(american: +110)),
                          spread: nil, total: nil),
                    Quote(book: .fanduel, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: +105), away: Odds(american: -110)),
                          spread: nil, total: nil),
                    Quote(book: .pointsbet, market: .moneyline,
                          moneyline: Moneyline(home: Odds(american: -108), away: Odds(american: +108)),
                          spread: nil, total: nil)
                ]
            ]
            
            return Game(
                id: UUID().uuidString,
                sport: sport,
                league: sport.display,
                homeTeam: homeTeam,
                awayTeam: awayTeam,
                startTime: gameTime,
                quotes: oddsScenarios[index % oddsScenarios.count]
            )
        }
        
        return Array(games)
    }
}
