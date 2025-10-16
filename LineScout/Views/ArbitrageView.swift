//
//  ArbitrageView.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import SwiftUI

struct ArbitrageView: View {
    @EnvironmentObject var arbitrageVM: ArbitrageVM
    @EnvironmentObject var compareVM: CompareVM
    @State private var selectedGame: Game?
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header
                VStack(spacing: 12) {
                    HStack {
                        Text("Arbitrage Scanner")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Button(action: {
                            Task {
                                await compareVM.refresh(force: true)
                            }
                        }) {
                            Image(systemName: "arrow.clockwise")
                                .font(.title2)
                        }
                        .disabled(compareVM.isLoading)
                    }
                    
                    Text("Find guaranteed profit opportunities")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(.systemGray6))
                
                // Content
                if compareVM.isLoading {
                    Spacer()
                    ProgressView("Scanning for arbitrage...")
                        .font(.headline)
                    Spacer()
                } else if let error = compareVM.error {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.system(size: 50))
                            .foregroundColor(.orange)
                        
                        Text("Error loading games")
                            .font(.headline)
                        
                        Text(error)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    Spacer()
                } else if compareVM.games.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "dollarsign.circle")
                            .font(.system(size: 50))
                            .foregroundColor(.blue)
                        
                        Text("No games available")
                            .font(.headline)
                        
                        Text("Try refreshing or selecting a different sport")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    Spacer()
                } else {
                    List {
                        ForEach(compareVM.games) { game in
                            GameArbitrageSection(
                                game: game,
                                arbitrageVM: arbitrageVM,
                                oddsFormat: compareVM.oddsFormat
                            )
                        }
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationBarHidden(true)
        }
        .task {
            await compareVM.refresh()
        }
    }
}

struct GameArbitrageSection: View {
    let game: Game
    @ObservedObject var arbitrageVM: ArbitrageVM
    let oddsFormat: OddsFormat
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Game header
            Button(action: {
                withAnimation(.easeInOut(duration: 0.2)) {
                    isExpanded.toggle()
                }
            }) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(game.awayTeam)
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        Text("vs")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text(game.homeTeam)
                            .font(.headline)
                            .foregroundColor(.primary)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(game.startTime.shortTime())
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 4)
            }
            .buttonStyle(PlainButtonStyle())
            
            // Arbitrage results
            if isExpanded {
                VStack(spacing: 8) {
                    Button(action: {
                        arbitrageVM.scanMoneyline(game: game)
                    }) {
                        HStack {
                            Image(systemName: "magnifyingglass")
                            Text("Scan for Arbitrage")
                        }
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.blue)
                        .cornerRadius(8)
                    }
                    
                    if !arbitrageVM.results.isEmpty {
                        ForEach(Array(arbitrageVM.results.enumerated()), id: \.offset) { index, result in
                            ArbitrageResultView(result: result, oddsFormat: oddsFormat)
                        }
                    } else if arbitrageVM.results.isEmpty && !isExpanded {
                        Text("Tap 'Scan for Arbitrage' to find opportunities")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .italic()
                    }
                }
                .padding(.top, 8)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}

struct ArbitrageResultView: View {
    let result: ArbitrageResult
    let oddsFormat: OddsFormat
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Header with profit info
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Arbitrage Opportunity")
                        .font(.headline)
                        .foregroundColor(.green)
                    
                    Text("Guaranteed Profit: \(Money.format(result.guaranteedProfit))")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.green)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 2) {
                    Text("Margin: \(String(format: "%.2f", result.margin))%")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Text("Investment: \(Money.format(result.invest))")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            // Betting legs
            VStack(alignment: .leading, spacing: 4) {
                Text("Betting Strategy:")
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                ForEach(Array(result.legs.keys.sorted()), id: \.self) { leg in
                    if let odds = result.legs[leg], let stake = result.stakes[leg] {
                        HStack {
                            Text(leg)
                                .font(.caption)
                                .foregroundColor(.secondary)
                            
                            Spacer()
                            
                            Text(odds.formatted(oddsFormat))
                                .font(.caption)
                                .fontWeight(.medium)
                            
                            Text("•")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            
                            Text(Money.format(stake))
                                .font(.caption)
                                .fontWeight(.medium)
                        }
                    }
                }
            }
            .padding(.top, 4)
        }
        .padding()
        .background(Color.green.opacity(0.1))
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.green.opacity(0.3), lineWidth: 1)
        )
    }
}

#Preview {
    ArbitrageView()
        .environmentObject(ArbitrageVM())
        .environmentObject(CompareVM(repo: OddsRepository(provider: MockOddsProvider.shared)))
}
