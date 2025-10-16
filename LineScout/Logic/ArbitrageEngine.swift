import Foundation

struct ArbitrageResult: Hashable {
    let books: [Book]
    let legs: [String: Odds]
    let invest: Double
    let stakes: [String: Double]
    let guaranteedProfit: Double
    let margin: Double // (1 - sum implied) * 100
}


struct ArbitrageEngine {
    static func twoWay(home: Odds, away: Odds, invest: Double = 100) -> ArbitrageResult? {
        let pSum = home.impliedProbability + away.impliedProbability
        guard pSum < 1.0 else { return nil }
        let stakeHome = invest * (away.decimal / (home.decimal + away.decimal))
        let stakeAway = invest - stakeHome
        let profitHome = stakeHome * (home.decimal - 1.0) - stakeAway
        let profitAway = stakeAway * (away.decimal - 1.0) - stakeHome
        let guaranteed = max(min(profitHome, profitAway), 0)
        return ArbitrageResult(
            books: [.draftkings, .fanduel],
            legs: ["Home": home, "Away": away],
            invest: invest,
            stakes: ["Home": stakeHome, "Away": stakeAway],
            guaranteedProfit: guaranteed,
            margin: (1.0 - pSum) * 100.0
        )
    }
    
    
    static func threeWay(_ o1: Odds, _ oX: Odds, _ o2: Odds, invest: Double = 100) -> ArbitrageResult? {
        let pSum = o1.impliedProbability + oX.impliedProbability + o2.impliedProbability
        guard pSum < 1.0 else { return nil }
        // Equalize payout method
        let k = invest / (o1.impliedProbability * o1.decimal + oX.impliedProbability * oX.decimal + o2.impliedProbability * o2.decimal)
        let s1 = k * o1.impliedProbability * o1.decimal
        let sX = k * oX.impliedProbability * oX.decimal
        let s2 = k * o2.impliedProbability * o2.decimal
        let payout = s1 * o1.decimal
        let guaranteed = payout - invest
        return ArbitrageResult(
            books: [.pinnacle, .betmgm, .caesars],
            legs: ["Home": o1, "Draw": oX, "Away": o2],
            invest: invest,
            stakes: ["Home": s1, "Draw": sX, "Away": s2],
            guaranteedProfit: guaranteed,
            margin: (1.0 - pSum) * 100.0
        )
    }//
}
