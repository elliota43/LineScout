//
//  CompareView.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import SwiftUI

struct CompareView: View {
    @EnvironmentObject var viewModel: CompareVM
    @State private var showingGameDetail: Game?
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Header with sport and market selection
                VStack(spacing: 12) {
                    HStack {
                        Text("LineScout")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Spacer()
                        
                        Button(action: {
                            Task {
                                await viewModel.refresh(force: true)
                            }
                        }) {
                            Image(systemName: "arrow.clockwise")
                                .font(.title2)
                        }
                        .disabled(viewModel.isLoading)
                    }
                    
                    HStack(spacing: 16) {
                        // Sport Picker
                        Picker("Sport", selection: $viewModel.sport) {
                            ForEach(Sport.allCases) { sport in
                                Text(sport.display).tag(sport)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                        .onChange(of: viewModel.sport) { _ in
                            Task {
                                await viewModel.refresh()
                            }
                        }
                        
                        // Market Picker
                        Picker("Market", selection: $viewModel.market) {
                            ForEach(Market.allCases) { market in
                                Text(market.display).tag(market)
                            }
                        }
                        .pickerStyle(SegmentedPickerStyle())
                        .onChange(of: viewModel.market) { _ in
                            Task {
                                await viewModel.refresh()
                            }
                        }
                        
                        // Odds Format Picker
                        Picker("Format", selection: $viewModel.oddsFormat) {
                            ForEach(OddsFormat.allCases, id: \.self) { format in
                                Text(format.rawValue.capitalized).tag(format)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                
                // Content
                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Loading games...")
                        .font(.headline)
                    Spacer()
                } else if let error = viewModel.error {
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
                        
                        Button("Retry") {
                            Task {
                                await viewModel.refresh(force: true)
                            }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                    Spacer()
                } else if viewModel.games.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "sportscourt")
                            .font(.system(size: 50))
                            .foregroundColor(.blue)
                        
                        Text("No games available")
                            .font(.headline)
                        
                        Text("Try selecting a different sport or market")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    Spacer()
                } else {
                    List(viewModel.games) { game in
                        GameRowView(game: game, oddsFormat: viewModel.oddsFormat)
                            .onTapGesture {
                                showingGameDetail = game
                            }
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationBarHidden(true)
        }
        .sheet(item: $showingGameDetail) { game in
            GameDetailView(game: game, oddsFormat: viewModel.oddsFormat)
        }
        .task {
            await viewModel.refresh()
        }
    }
}

struct GameRowView: View {
    let game: Game
    let oddsFormat: OddsFormat
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Game info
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
                    
                    Text(game.league)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            // Best lines
            let (homeQuote, awayQuote) = BestLinePicker.bestMoneyLine(for: game)
            if homeQuote != nil || awayQuote != nil {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Best Lines")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        HStack(spacing: 12) {
                            if let homeQuote = homeQuote {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Home")
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                    
                                    HStack(spacing: 4) {
                                        Text(homeQuote.moneyline?.home.formatted(oddsFormat) ?? "N/A")
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                        
                                        Text(homeQuote.book.display)
                                            .font(.caption2)
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                            
                            if let awayQuote = awayQuote {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("Away")
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                    
                                    HStack(spacing: 4) {
                                        Text(awayQuote.moneyline?.away.formatted(oddsFormat) ?? "N/A")
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                        
                                        Text(awayQuote.book.display)
                                            .font(.caption2)
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                        }
                    }
                    
                    Spacer()
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    CompareView()
        .environmentObject(CompareVM(repo: OddsRepository(provider: MockOddsProvider.shared)))
}
