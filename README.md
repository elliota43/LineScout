# LineScout - Sports Betting Odds Comparison & Arbitrage Scanner

A SwiftUI iOS app for comparing sports betting odds across multiple sportsbooks and finding arbitrage opportunities.

## Features

### 🏈 Compare Tab
- View upcoming games across different sports (NFL, NBA, MLB, NHL, NCAA)
- Compare moneyline odds from multiple sportsbooks
- Switch between American and Decimal odds formats
- Tap games for detailed odds comparison
- Real-time data refresh

### 💰 Arbitrage Tab
- Scan games for guaranteed profit opportunities
- Calculate optimal betting amounts for arbitrage
- View potential profit margins
- Set custom bankroll amounts
- Detailed betting strategy breakdown

### ⚙️ Settings Tab
- Adjust bankroll for arbitrage calculations
- App information and disclaimers

## Technical Architecture

### Models
- `Game`: Represents a sporting event with team info and quotes
- `Quote`: Contains odds data from a specific sportsbook
- `Odds`: Handles American/Decimal odds conversion
- `ArbitrageResult`: Stores calculated arbitrage opportunities

### ViewModels
- `CompareVM`: Manages game data and filtering
- `ArbitrageVM`: Handles arbitrage calculations and bankroll

### Logic
- `ArbitrageEngine`: Core arbitrage calculation algorithms
- `BestLinePicker`: Finds optimal odds across sportsbooks

### Networking
- `OddsProvider`: Protocol for data fetching
- `MockOddsProvider`: Mock data for development/testing

## Getting Started

1. Open `LineScout.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project

## Current Status: MVP Complete ✅

The app includes:
- ✅ Complete UI with tab navigation
- ✅ Odds comparison functionality
- ✅ Arbitrage scanning and calculation
- ✅ Settings and bankroll management
- ✅ Mock data for testing
- ✅ Responsive design and error handling

## Future Enhancements

- Real API integration (TheOddsAPI, etc.)
- Additional markets (spreads, totals)
- Historical data and trends
- Push notifications for arbitrage opportunities
- User accounts and saved preferences
- More sophisticated arbitrage algorithms

## Disclaimer

This app is for educational purposes only. Sports betting involves risk and may not be legal in your jurisdiction. Please gamble responsibly.
