//
//  GameDetailView.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import SwiftUI

struct GameDetailView: View {
    let game: Game
    let oddsFormat: OddsFormat
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Game header
                    VStack(alignment: .leading, spacing: 8) {
                        Text(game.league)
                            .font(.headline)
                            .foregroundColor(.secondary)
                        
                        HStack {
                            Text(game.awayTeam)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("vs")
                                .font(.title3)
                                .foregroundColor(.secondary)
                            
                            Text(game.homeTeam)
                                .font(.title2)
                                .fontWeight(.bold)
                        }
                        
                        Text("Starts at \(game.startTime.shortTime())")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Moneyline odds comparison
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Moneyline Odds")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        LazyVStack(spacing: 8) {
                            ForEach(game.quotes.filter { $0.market == .moneyline && $0.moneyline != nil }) { quote in
                                MoneylineQuoteRow(quote: quote, oddsFormat: oddsFormat)
                            }
                        }
                    }
                    
                    // Best lines summary
                    let (homeQuote, awayQuote) = BestLinePicker.bestMoneyLine(for: game)
                    if homeQuote != nil || awayQuote != nil {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Best Lines")
                                .font(.headline)
                                .fontWeight(.semibold)
                            
                            HStack(spacing: 16) {
                                if let homeQuote = homeQuote {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Home")
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                        
                                        HStack {
                                            Text(homeQuote.moneyline?.home.formatted(oddsFormat) ?? "N/A")
                                                .font(.title3)
                                                .fontWeight(.bold)
                                            
                                            Text("@ \(homeQuote.book.display)")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    .padding()
                                    .background(Color.blue.opacity(0.1))
                                    .cornerRadius(8)
                                }
                                
                                if let awayQuote = awayQuote {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("Away")
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                        
                                        HStack {
                                            Text(awayQuote.moneyline?.away.formatted(oddsFormat) ?? "N/A")
                                                .font(.title3)
                                                .fontWeight(.bold)
                                            
                                            Text("@ \(awayQuote.book.display)")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    .padding()
                                    .background(Color.blue.opacity(0.1))
                                    .cornerRadius(8)
                                }
                            }
                        }
                    }
                    
                    Spacer(minLength: 20)
                }
                .padding()
            }
            .navigationTitle("Game Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct MoneylineQuoteRow: View {
    let quote: Quote
    let oddsFormat: OddsFormat
    
    var body: some View {
        HStack {
            // Book name
            Text(quote.book.display)
                .font(.subheadline)
                .fontWeight(.medium)
                .frame(width: 80, alignment: .leading)
            
            Spacer()
            
            // Home odds
            if let moneyline = quote.moneyline {
                Text(moneyline.home.formatted(oddsFormat))
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .frame(width: 60, alignment: .center)
                
                Text("•")
                    .foregroundColor(.secondary)
                
                // Away odds
                Text(moneyline.away.formatted(oddsFormat))
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .frame(width: 60, alignment: .center)
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(Color(.systemBackground))
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color(.systemGray4), lineWidth: 1)
        )
    }
}

#Preview {
    let mockGame = Game(
        id: "1",
        sport: .mlb,
        league: "MLB",
        homeTeam: "Yankees",
        awayTeam: "Red Sox",
        startTime: Date().addingTimeInterval(3600),
        quotes: [
            Quote(book: .draftkings, market: .moneyline,
                  moneyline: Moneyline(home: Odds(american: -115), away: Odds(american: +105)),
                  spread: nil, total: nil),
            Quote(book: .fanduel, market: .moneyline,
                  moneyline: Moneyline(home: Odds(american: -110), away: Odds(american: +108)),
                  spread: nil, total: nil)
        ]
    )
    
    GameDetailView(game: mockGame, oddsFormat: .american)
}
