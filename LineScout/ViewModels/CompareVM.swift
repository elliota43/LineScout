//
//  CompareVM.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import Foundation
import SwiftUI

@MainActor
final class CompareVM: ObservableObject {
    @Published var sport: Sport = .mlb
    @Published var market: Market = .moneyline
    @Published var games: [Game] = []
    @Published var isLoading = false
    @Published var error: String?
    @Published var oddsFormat: OddsFormat = .american
    
    private let repo: OddsRepository
    init(repo: OddsRepository) { self.repo = repo }
    
    func refresh(force: Bool = false ) async {
        isLoading = true; defer { isLoading = false }
        do { games = try await repo.getGames(sport: sport, markets: [market], force: force ) }
        catch { self.error = error.localizedDescription }
    }
}
