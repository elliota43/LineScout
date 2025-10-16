//
//  ContentView.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var compareVM = CompareVM(repo: OddsRepository(provider: MockOddsProvider.shared))
    @StateObject private var arbitrageVM = ArbitrageVM()
    
    var body: some View {
        TabView {
            CompareView()
                .environmentObject(compareVM)
                .tabItem {
                    Image(systemName: "chart.bar.xaxis")
                    Text("Compare")
                }
            
            ArbitrageView()
                .environmentObject(arbitrageVM)
                .environmentObject(compareVM)
                .tabItem {
                    Image(systemName: "dollarsign.circle")
                    Text("Arbitrage")
                }
            
            SettingsView()
                .environmentObject(arbitrageVM)
                .tabItem {
                    Image(systemName: "gear")
                    Text("Settings")
                }
        }
        .accentColor(.blue)
    }
}

#Preview {
    ContentView()
}
