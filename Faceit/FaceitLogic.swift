//
//  FaceitLogic.swift
//  Faceit
//
//  Created by Bakdaulet Yeskermes on 19.04.2026.
//

import Foundation
import CoreGraphics

struct FaceitLogic {
    
    static func levelImageName(for level: Int) -> String {
        switch level {
        case 1: return "lvl1"
        case 2: return "lvl2"
        case 5: return "lvl5"
        case 8: return "lvl8"
        default: return "lvl"
        }
    }
    
    static func calculateWinRate(wins: Int, losses: Int) -> Int {
        let total = wins + losses
        guard total > 0 else { return 0 }
        return Int((Double(wins) / Double(total)) * 100)
    }
    
    static func calculateEloProgress(current: Int, minElo: Int, maxElo: Int) -> CGFloat {
        guard maxElo > minElo else { return 0 }
        let progress = CGFloat(current - minElo) / CGFloat(maxElo - minElo)
        return min(max(progress, 0), 1)
    }
    
    static func eloChangeText(_ change: Int) -> String {
        change >= 0 ? "+\(change)" : "\(change)"
    }
}
