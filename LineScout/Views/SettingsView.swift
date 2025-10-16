//
//  SettingsView.swift
//  LineScout
//
//  Created by Elliot Anderson on 10/16/25.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var arbitrageVM: ArbitrageVM
    @State private var showingBankrollEditor = false
    
    var body: some View {
        NavigationView {
            List {
                Section("Bankroll") {
                    HStack {
                        Text("Current Bankroll")
                        Spacer()
                        Text(Money.format(arbitrageVM.bankroll))
                            .foregroundColor(.secondary)
                    }
                    
                    Button("Edit Bankroll") {
                        showingBankrollEditor = true
                    }
                }
                
                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("Build")
                        Spacer()
                        Text("MVP")
                            .foregroundColor(.secondary)
                    }
                }
                
                Section("Disclaimer") {
                    Text("This app is for educational purposes only. Sports betting involves risk and may not be legal in your jurisdiction. Please gamble responsibly.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
        .sheet(isPresented: $showingBankrollEditor) {
            BankrollEditorView()
                .environmentObject(arbitrageVM)
        }
    }
}

struct BankrollEditorView: View {
    @EnvironmentObject var arbitrageVM: ArbitrageVM
    @Environment(\.dismiss) private var dismiss
    @State private var newBankroll: String = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Set Your Bankroll")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Enter the amount you want to use for arbitrage calculations")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Bankroll Amount")
                        .font(.headline)
                    
                    HStack {
                        Text("$")
                            .font(.title2)
                            .foregroundColor(.secondary)
                        
                        TextField("100.00", text: $newBankroll)
                            .font(.title2)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                }
                
                Spacer()
                
                HStack(spacing: 16) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .buttonStyle(.bordered)
                    
                    Button("Save") {
                        if let amount = Double(newBankroll), amount > 0 {
                            arbitrageVM.bankroll = amount
                            dismiss()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(newBankroll.isEmpty || Double(newBankroll) == nil || Double(newBankroll)! <= 0)
                }
            }
            .padding()
            .navigationTitle("Edit Bankroll")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                newBankroll = String(format: "%.2f", arbitrageVM.bankroll)
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(ArbitrageVM())
}
